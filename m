From: "thytom" <thytom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: gcc-arm-embedded-13
Date: Fri, 24 Jan 2025 10:40:26 +0000
Message-ID: <363902.c2612211212@nixpkgs.nixlore.dev>
In-Reply-To: <363902@nixpkgs.nixlore.dev>
References: <363902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/363902#issuecomment-2612211212
X-GitHub-Login: thytom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also experiencing this problem. The package appears to build using `nix-shell -p gcc-arm-embedded-13`.

Diff between v12 (which works fine) and v13 `package.nix`:
```diff
<   version = "12.3.rel1";
---
>   version = "13.3.rel1";
25a26
>     # hashes obtained from location ${url}.sha256asc
28,31c29,32
<         aarch64-darwin = "sha256-Oy7uC99xwbvrPDt0JPv3vZ1cPw9aOkp4FZyeOtIZ570=";
<         aarch64-linux = "sha256-FMBIfVdT9gcdJOVoiB98fmf4DdgxZd7FFks3MTlK9DE=";
<         x86_64-darwin = "sha256-5u2L+TD62c4z4SCrkLNpV7H3efzKpt5snKmliYLAQpE=";
<         x86_64-linux = "sha256-EqKBVkQxjrzOr4S+q7Zl0JJLbnniEEhFLFMxpWMyswk=";
---
>         aarch64-darwin = "fb6921db95d345dc7e5e487dd43b745e3a5b4d5c0c7ca4f707347148760317b4";
>         aarch64-linux = "c8824bffd057afce2259f7618254e840715f33523a3d4e4294f471208f976764";
>         x86_64-darwin = "1ab00742d1ed0926e6f227df39d767f8efab46f5250505c29cb81f548222d794";
>         x86_64-linux = "95c011cee430e64dd6087c75c800f04b9c49832cc1000127a92a97f9c8d83af4";
```
nix-info:
```
❯ nix-shell -p nix-info --run "nix-info -m"
warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels' does not exist, ignoring
warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels' does not exist, ignoring
warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels' does not exist, ignoring
warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels' does not exist, ignoring
 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.2.0, macOS 15.2`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.24.11`
 - nixpkgs: `/nix/store/i5w05ma068dwdfd8j7pr7whskiil4ig1-source`
```
