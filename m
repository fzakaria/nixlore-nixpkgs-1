From: "6543" <6543@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services.libvirtd.autoSnapshot: init
Date: Thu, 30 Jan 2025 15:31:27 +0000
Message-ID: <377840.c2624820711@nixpkgs.nixlore.dev>
In-Reply-To: <377840@nixpkgs.nixlore.dev>
References: <377840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377840#issuecomment-2624820711
X-GitHub-Login: 6543
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The script thats generaged by the demo config ( **klick this text to show full script** )
```bash
#!/nix/store/gwgqdl0242ymlikq9s9s62gkp5cvyal3-bash-5.2p37/bin/bash
set -e

set -eo pipefail

# Initialize failure tracking
failed=""

# Define the VM snapshot function
function snap_vm() {
  local vmName="$1"
  local snapshotType="$2"
  local keep="$3"

  # Add validation for VM name
  if ! echo "$vmName" | /nix/store/vniy1y5n8g28c55y7788npwc4h09fh7c-gnugrep-3.11/bin/grep -qE '^[a-zA-Z0-9_.-]+$'; then
    echo "Invalid VM name: '$vmName'"
    failed="$failed $vmName"
    return
  fi

  echo "Processing VM: $vmName"

  # Check if VM exists
  if ! /nix/store/xaclclvfw0hhr9iwrbwdf9j25sd81j1p-libvirt-10.9.0/bin/virsh dominfo "$vmName" >/dev/null 2>&1; then
    echo "VM '$vmName' does not exist, skipping"
    return
  fi

  # Create new snapshot
  local snapshot_name
  snapshot_name="autosnap_$(date +%Y-%m-%d_%H%M%S)"
  local snapshot_opts=""
  [[ "$snapshotType" == "external" ]] && snapshot_opts="--disk-only"
  if ! /nix/store/xaclclvfw0hhr9iwrbwdf9j25sd81j1p-libvirt-10.9.0/bin/virsh snapshot-create-as \
    "$vmName" \
    "$snapshot_name" \
    "Automatic backup snapshot" \
    $snapshot_opts \
    --atomic; then
    echo "Failed to create snapshot for $vmName"
    failed="$failed $vmName"
    return
  fi

  # List all automatic snapshots for this VM
  readarray -t SNAPSHOTS < <(/nix/store/xaclclvfw0hhr9iwrbwdf9j25sd81j1p-libvirt-10.9.0/bin/virsh snapshot-list "$vmName" --name | /nix/store/vniy1y5n8g28c55y7788npwc4h09fh7c-gnugrep-3.11/bin/grep "^autosnap_")

  # Count snapshots
  local snapshot_count=${#SNAPSHOTS[@]}

  # Delete old snapshots if we have more than the keep limit
  if [[ $snapshot_count -gt $keep ]]; then
    # Sort snapshots by date (they're named with date prefix)
    readarray -t TO_DELETE < <(printf '%s\n' "${SNAPSHOTS[@]}" | /nix/store/6wgd8c9vq93mqxzc7jhkl86mv6qbc360-coreutils-9.5/bin/sort | /nix/store/6wgd8c9vq93mqxzc7jhkl86mv6qbc360-coreutils-9.5/bin/head -n -$keep)
    for snap in "${TO_DELETE[@]}"; do
      echo "Removing old snapshot $snap from $vmName"

      # Check if snapshot is internal or external
      local snapshot_location
      snapshot_location=$(/nix/store/xaclclvfw0hhr9iwrbwdf9j25sd81j1p-libvirt-10.9.0/bin/virsh snapshot-info "$vmName" --snapshotname "$snap" | /nix/store/vniy1y5n8g28c55y7788npwc4h09fh7c-gnugrep-3.11/bin/grep "Location:" | /nix/store/scgfwh3z1s3l2vhvyjsgfgx5ql552sls-gawk-5.3.1/bin/awk '{print $2}')

      local delete_opts=""
      [[ "$snapshot_location" == "internal" ]] && delete_opts="--metadata"

      if ! /nix/store/xaclclvfw0hhr9iwrbwdf9j25sd81j1p-libvirt-10.9.0/bin/virsh snapshot-delete "$vmName" "$snap" $delete_opts; then
        echo "Failed to remove snapshot $snap from $vmName"
        failed="$failed $vmName(cleanup)"
      fi
    done
  fi
}

# Process specific VMs from the list
snap_vm 'test' external 2



# Report any failures
if [ -n "$failed" ]; then
  echo "Snapshot operation failed for:$failed"
  exit 1
fi

exit 0


```
