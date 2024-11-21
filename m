From: "nitinkmr333" <nitinkmr333@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Clevis does not decrypt non-root partitions using TPM2 at boot
Date: Thu, 21 Nov 2024 03:43:58 +0000
Message-ID: <357755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/357755
X-GitHub-Login: nitinkmr333
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

I have a bcachefs encrypted partition which I am trying to automatically decrypt with TPM2 using Clevis (https://github.com/latchset/clevis) and mount at boot.
`boot.initrd.clevis` can be used to unlock encrypted partitions (luks, bcachefs & zfs). Clevis works as expected when unlocking root partition (primary SSD where OS is installed) but not when using non-root partitions (secondary SSD).

Current configuration:

I have created a Clevis JWE file at `/etc/nixos/storage.jwe` to unlock a partition (secondary SSD partition).
![image](https://github.com/user-attachments/assets/28dcda18-7367-415f-8dd6-07aa4abfbb40)

hardware-configuration.nix:
```
# clevis
  boot.initrd.clevis = {
    enable = true;
      devices = {
        "/dev/disk/by-uuid/6c9056a1-f409-460f-9bd8-51056b52fdbc".secretFile = "/etc/nixos/storage.jwe";
      };
  };

# Storage
  fileSystems."/run/media/nitin/Storage" =
    { device = "/dev/disk/by-uuid/6c9056a1-f409-460f-9bd8-51056b52fdbc";
      fsType = "bcachefs";
    };
```
(I also made sure to add "tpm_crb" in `boot.initrd.availableKernelModules` as it is required for Clevis to work)

## Steps To Reproduce

Steps to reproduce the behavior:

1. Add the above configuration (filesystem and clevis) in hardware-configuration.nix (make sure to use `/dev/disk/...` format in "fileSystems" section instead of `UUID=...`, otherwise boot fails).
2. Encrypted root partition is automatically decrypted and mounted at boot (working as expected).
3. Encrypted non-root partitions are not decrypted resulting in user having to manually enter password at boot (see **Screenshots** section).

## Expected behavior

storage.jwe (created using clevis) should be used to automatically decrypt and mount non-root partitions at boot.

## Screenshots

The script to decrypt partition does not work and user has to manually enter password at boot-
![IMG_2024-11-21-08-12-38-443](https://github.com/user-attachments/assets/39890bba-ba4c-4b92-b3cb-1e46cc8c8a1d)
(ignore ACPI BIOS errors)

## Additional context

I checked the systemd service responsible for decrypting and mounting the drive-

unlock-bcachefs-run-media-nitin-Storage.service
```
❯ cat /etc/systemd/system/unlock-bcachefs-run-media-nitin-Storage.service
[Unit]
After=dev-disk-by\x2duuid-6c9056a1\x2df409\x2d460f\x2d9bd8\x2d51056b52fdbc.device
Before=run-media-nitin-Storage.mount shutdown.target
BindsTo=dev-disk-by\x2duuid-6c9056a1\x2df409\x2d460f\x2d9bd8\x2d51056b52fdbc.device
Conflicts=shutdown.target
DefaultDependencies=false
Description=Unlock bcachefs for /run/media/nitin/Storage

[Service]
Environment="LOCALE_ARCHIVE=/nix/store/5yark2rk9ms712zah7qvjx9hv5idpnjb-glibc-locales-2.40-36/lib/locale/locale-archive"
Environment="PATH=/nix/store/k48bha2fjqzarg52picsdfwlqx75aqbb-coreutils-9.5/bin:/nix/store/lfhmpajzgfmgl8xrdvp2r9hdi2rf17wy-findutils-4.10.0/bin:/nix/store/14aswfz6pm8zvyyy927xzmi8x4rnvlc8-gnugrep-3.11/bin:/nix/store/gvivnz7rb2gz1vy7d9mdxgzj9didz7w2-gnused-4.9/bin:/nix/store/ivqjhj99firnjq7gp14qf35821viwi5m-systemd-256.7/bin:/nix/store/k48bha2fjqzarg52picsdfwlqx75aqbb-coreutils-9.5/sbin:/nix/store/lfhmpajzgfmgl8xrdvp2r9hdi2rf17wy-findutils-4.10.0/sbin:/nix/store/14aswfz6pm8zvyyy927xzmi8x4rnvlc8-gnugrep-3.11/sbin:/nix/store/gvivnz7rb2gz1vy7d9mdxgzj9didz7w2-gnused-4.9/sbin:/nix/store/ivqjhj99firnjq7gp14qf35821viwi5m-systemd-256.7/sbin"
Environment="TZDIR=/nix/store/218rvnizgdhfkwp9ly4y4ji82lfarcgb-tzdata-2024b/share/zoneinfo"
ExecCondition=/nix/store/2id7n8p38x1c56wvgw8c0rj0nm38qzq7-bcachefs-tools-1.13.0/bin/bcachefs unlock -c "/dev/disk/by-uuid/6c9056a1-f409-460f-9bd8-51056b52fdbc"
ExecStart=/nix/store/75smg7ihjjyiwla1fmdx64iqf5wqgkqj-unit-script-unlock-bcachefs-run-media-nitin-Storage-start/bin/unlock-bcachefs-run-media-nitin-Storage-start
RemainAfterExit=true
Restart=on-failure
RestartMode=direct
Type=oneshot
```
I then checked the script being run at ExecStart-
```
❯ cat /nix/store/75smg7ihjjyiwla1fmdx64iqf5wqgkqj-unit-script-unlock-bcachefs-run-media-nitin-Storage-start/bin/unlock-bcachefs-run-media-nitin-Storage-start
#!/nix/store/0irlcqx2n3qm6b1pc9rsd2i8qpvcccaj-bash-5.2p37/bin/bash
set -e

if /nix/store/bvw4mzns05c4msdh4xsvjbm5j98ia3bp-clevis-20/bin/clevis decrypt < "/etc/clevis//dev/disk/by-uuid/6c9056a1-f409-460f-9bd8-51056b52fdbc.jwe" | /nix/store/2id7n8p38x1c56wvgw8c0rj0nm38qzq7-bcachefs-tools-1.13.0/bin/bcachefs unlock "/dev/disk/by-uuid/6c9056a1-f409-460f-9bd8-51056b52fdbc"
then
  printf "unlocked /run/media/nitin/Storage using clevis\n"
else
  printf "falling back to interactive unlocking...\n"
  /nix/store/ivqjhj99firnjq7gp14qf35821viwi5m-systemd-256.7/bin/systemd-ask-password --timeout=0 "enter passphrase for /run/media/nitin/Storage" | exec /nix/store/2id7n8p38x1c56wvgw8c0rj0nm38qzq7-bcachefs-tools-1.13.0/bin/bcachefs unlock "/dev/disk/by-uuid/6c9056a1-f409-460f-9bd8-51056b52fdbc"
fi
```
The issue is caused by this command- `/nix/store/bvw4mzns05c4msdh4xsvjbm5j98ia3bp-clevis-20/bin/clevis decrypt < "/etc/clevis//dev/disk/by-uuid/6c9056a1-f409-460f-9bd8-51056b52fdbc.jwe"`. Here, `6c9056a1-f409-460f-9bd8-51056b52fdbc.jwe` file is not present in `/etc/clevis/...` resulting in the command failing-
![Screenshot_20241121_080629](https://github.com/user-attachments/assets/7513fc1d-7f46-4bb1-a0c7-8f29facbca3b)

Note- The path above in decrypt command is combination of `/etc/clevis/` and `/dev/disk/by-uuid/6c9056a1-f409-460f-9bd8-51056b52fdbc.jwe` (taken from `boot.initrd.clevis.devices`) resulting in two `/` (forward slash). It still works, but we should probably only keep one. Also, using `UUID=...` does not work. Only `/dev/disk/by-uuid/...` works.

**Workaround**:
We can create symlink of `/etc/nixos/storage.jwe` to above directory using `environment.etc`.

hardware-configuration.nix
```
# clevis - workaround drive unlock bug
  environment.etc.unlock-bcachefs-storage = {
    source = ./storage.jwe;
    target = "clevis/dev/disk/by-uuid/6c9056a1-f409-460f-9bd8-51056b52fdbc.jwe";
  };
```
![image](https://github.com/user-attachments/assets/828a850e-b079-4113-9969-f2c658b4f1ab)

Decrypt command will now successfully decrypt the partition at boot as the jwe file is now present at the path it is looking at.

## Metadata
```
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.11.5-zen1, NixOS, 24.11 (Vicuna), 24.11.20241116.057f63b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - nixpkgs: `/nix/store/idq1bmwwy9rlkc21hccvx42wlwpxsx1f-source`
```
## Notify maintainers

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/357755
