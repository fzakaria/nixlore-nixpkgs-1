From: "kuruczgy" <kuruczgy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/systemd-boot: different generations cannot use different device trees
Date: Wed, 28 Aug 2024 20:46:05 +0000
Message-ID: <338024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/338024
X-GitHub-Login: kuruczgy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

The device tree support introduced in #319422 has an issue where the name of the device tree file copied to the ESP has the same name for all generations, making all generations boot with the device tree corresponding to the oldest one.

### Steps To Reproduce
1. Set `hardware.deviceTree.enable = true` and `hardware.deviceTree.name = "qcom/x1e80100-lenovo-yoga-slim7x.dtb"`.
2. Update your kernel, which also brings with it an updated device tree.
3. Observe that all device trees are attempted to be written to `$ESP/EFI/nixos/qcom-x1e80100-lenovo-yoga-slim7x.dtb.efi`. If this file already exists it will not be overwritten, making all generations boot with the oldest device tree.

### Expected behavior
Each generation boots with the device tree specified in its bootspec.

### Additional context
This is an issue with the `copy_from_file` function:
```python
def copy_from_file(file: str, dry_run: bool = False) -> str:
    store_file_path = os.path.realpath(file)
    suffix = os.path.basename(store_file_path)
    store_dir = os.path.basename(os.path.dirname(store_file_path))
    efi_file_path = f"{NIXOS_DIR}/{store_dir}-{suffix}.efi"
    if not dry_run:
        copy_if_not_exists(store_file_path, f"{BOOT_MOUNT_POINT}{efi_file_path}")
    return efi_file_path
```
This function assumes that `file` is contained in the root of a store directory, and computes `store_dir` as the parent of `file`. In my case, `store_dir` gets set to `qcom`, and so the resulting filename will be `qcom-x1e80100-lenovo-yoga-slim7x.dtb.efi`.

### Notify maintainers
@jmbaur
@colemickens you also might be interested

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/338024
