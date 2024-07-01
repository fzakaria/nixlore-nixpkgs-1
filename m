From: "StayBlue" <StayBlue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nvidia disable Open GPU doesn't seem to work on latest Nvidia package (555.58)
Date: Mon, 01 Jul 2024 21:11:32 +0000
Message-ID: <323886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/323886
X-GitHub-Login: StayBlue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When using the `production` driver instead of `latest`, setting `open = false;` in `hardware.nvidia` in my nixOS configuration. I use this command to check if GSP is being used or not.
```console
[user@system:~]$ nvidia-smi -q | grep "GSP"
```
On `latest`, it prints out the driver version, and on `production`, it prints out N/A. This likely has to do with this change in the 555 series of drivers ([source](https://www.nvidia.com/download/driverResults.aspx/228214/en-us/)):
```
The GSP firmware is now used by default on all GPUs which support it. It can be disabled by setting the kernel module parameter `NVreg_EnableGpuFirmware=0`. 
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. Set `package` in `hardware.nvidia` to `latest`.
1. Set `open = false;` in `hardware.nvidia`.
2. Build your nixOS configuration.
3. Check `nvidia-smi -q | grep "GSP"` and see that it says N/A.

### Expected behavior
When setting `open = false;`, it should disable the GSP firmware.

### Screenshots
N/A

### Additional context
N/A

### Notify maintainers
@abbradar @aidalgol @NickCao @Kiskae

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.9.7, NixOS, 24.11 (Vicuna), 24.11.20240701.8787882`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.4`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/icy87d2njy81v4bwm1r9a0xbksi56c5q-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/323886
