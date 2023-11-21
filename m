From: "sergeykranga" <sergeykranga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NixOS 23.05: EC2 Instance Status Check failure when using gp3 volumes and enabling cloud-init
Date: Tue, 21 Nov 2023 15:34:29 +0000
Message-ID: <268986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/268986
X-GitHub-Login: sergeykranga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.

We build NixOS AMIs for EC2 instances. We are currently migrating to NixOS 23.05, and we're facing an issue where enabling `cloud-init` while using `gp3` volumes breaks Instance Status Checks and causes the EC2 instance to fail starting up. This does not happen when using `standard` (`gp2`) volumes. This also doesn't happen neither on `gp3` nor on `standard` when using NixOS 22.11

### Steps To Reproduce
Steps to reproduce the behavior:
1. Create a file `ec2.nix` with the next content:
```
{ config, ... }:
{
  imports = [
    <nixpkgs/nixos/modules/virtualisation/amazon-image.nix>
  ];
  amazonImage.sizeMB = "auto";
  ec2.hvm = true;
  services.cloud-init.enable = true;
  system.stateVersion = config.system.nixos.release;
}
```
2. Create a script that would build the image, push it to S3, import that snapshot from S3 and register an AMI (this is a simplified version):
```
#!/usr/bin/env bash
set -eu
set -o pipefail

function read_image_info {
    if [ ! -e "$store_path/nix-support/image-info.json" ]; then
        log "Image missing metadata"
        exit 1
    fi
    jq -r "$1" "$store_path/nix-support/image-info.json"
}

volume_type="gp3" # will cause issues starting the ec2 instace
# volume_type="standard" # works fine
image_name="nixos-23.05-${volume_type}-test-ami"
s3_bucket="SELECT_YOUR_OWN_BUCKET"

# build the image
echo "building the image..."
store_path=$(nix-build --no-out-link '<nixpkgs/nixos/release.nix>' \
    --arg configuration "{ ... }: { imports = [ (import ./ec2.nix) ]; }" \
    -A amazonImage.x86_64-linux)
echo "store path: ${store_path}"

# upload to s3
echo "uploading the image to s3..."
image_file=$(read_image_info .file)
aws s3 cp "${image_file}" "s3://${s3_bucket}/${image_name}"

# import snapshot from s3 (make sure your `vmimport` role is allowed access to the s3 bucket)
echo "importing snapshot from s3..."
import_task_id="$(aws ec2 import-snapshot \
    --description "${image_name}" \
    --disk-container "{
        \"Format\": \"vhd\",
        \"UserBucket\": {
            \"S3Bucket\": \"${s3_bucket}\",
            \"S3Key\": \"${image_name}\"
        }}" \
    --query 'ImportTaskId' \
    --output text)"

# wait for snapshot to complete (simplified logic)
echo "waiting for import to complete..."
while true; do
    state="$(aws ec2 describe-import-snapshot-tasks \
        --import-task-ids "${import_task_id}" \
        --query 'ImportSnapshotTasks[0].SnapshotTaskDetail.Status' \
        --output text)"
    echo "import state: ${state}"

    if [ "${state}" == "completed" ]; then
        break
    fi

    sleep 10
done

# register image
echo "registering the image..."
snapshot_id="$(aws ec2 describe-import-snapshot-tasks \
    --import-task-ids "${import_task_id}" \
    --query 'ImportSnapshotTasks[0].SnapshotTaskDetail.SnapshotId' \
    --output text)"

image_logical_bytes=$(read_image_info .logical_bytes)
image_logical_gigabytes=$((($image_logical_bytes - 1) / 1024 / 1024 / 1024 + 1)) # Round to the next GB

block_device_mappings=(
    "DeviceName=/dev/sda1,Ebs={SnapshotId=$snapshot_id,VolumeSize=$image_logical_gigabytes,DeleteOnTermination=true,VolumeType=${volume_type}}"
)

aws ec2 register-image \
    --name "${image_name}" \
    --description "NixOS 23.05 AMI with ${volume_type} root block device" \
    --architecture x86_64 \
    --ena-support \
    --sriov-net-support simple \
    --virtualization-type hvm \
    --root-device-name /dev/sda1 \
    --block-device-mappings "${block_device_mappings[@]}" \
    --query 'ImageId'
```
3. Run the script. A new AMI should appear in your AWS account
4. Launch a new instance from this AMI
5. Observe that while `System status checks` of the instance pass, the `Instance status checks` fail after some time

### Expected behavior
The instance should launch normally and pass all EC2 health checks without issues

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Looking at EC2 system logs, we see that IMDS for some reason can't be reached:
```
fetch-ec2-metadata-start[944]: curl: (7) Failed to connect to 169.254.169.254 port 80 after 0 ms: Couldn't connect to server
```
### Notify maintainers
@illustris @jfroche

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.1, NixOS, 23.05 (Stoat), 23.05.4906.0c5678df521e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.6`
 - channels(scranga): `""`
 - channels(root): `"nixos-23.05, nixos-hardware"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/268986
