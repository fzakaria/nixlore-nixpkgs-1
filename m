From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: DaVinci Resolve Installation Issue: Crashes on Launch from nixpkgs-23.11, release-23.11, or unstable Branches.
Date: Tue, 02 Jan 2024 14:27:02 +0000
Message-ID: <278284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/278284
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Upon installing DaVinci Resolve from any of the branches` nixpkgs-23.11`, `release-23.11`, or `unstable` the application crashes immediately after launch.

### Steps To Reproduce
Follow these steps to observe the issue:

1. Add one of the specified package repositories (nixpkgs-23.11, release-23.11, or unstable) to your configuration file (flake, config, etc.).
2. Install the `davinci-resolve` package into your user's package list.
3. **Launch DaVinci Resolve** by executing the command `davinci-resolve` in the terminal. 

### Expected behavior
The expected behavior is for davinci-resolve to launch without any encountered issues.

### Screenshots
Launching via CLI:
![image](https://github.com/NixOS/nixpkgs/assets/79280720/319253f2-3e8a-44b1-8049-c480afcd8d03)

### Additional context
My system's GPU stack comprises an RX 6700 XT with ROCm. For driver files and packages, please refer to [Driver Files and Packages](https://gitlab.com/HiWhatName/NixOSConfig/-/blob/main/modules/drivers/AMDGPU.nix?ref_type=heads).

Additionally, logs for DaVinci Resolve are available in the user directory under ~/.local/share/DaVinciResolve/logs/.

[ResolveDebug.txt](https://pastebin.com/wRmxSHzq)
[ResolveDebug_C1.txt](https://pastebin.com/mTr3uQXg)

As a potential workaround, the documentation suggests [running the application as the root user](https://nixos.wiki/wiki/DaVinci_Resolve#Troubleshooting). 

Ownership of specific directories associated with the DaVinci Resolve installation indicates root user ownership:
```console
ls -al /nix/store/ | grep "davinci-resolve-18.6.4"
dr-xr-xr-x    4 root root        4096 Jan  1  1970 2ys9415bn58k09mzifca5970vll8zv9k-davinci-resolve-18.6.4-fhs
dr-xr-xr-x   10 root root        4096 Jan  1  1970 7lmlam4k902c1pgrn55h33jh1pkh5x1i-davinci-resolve-18.6.4-usr-target
dr-xr-xr-x   32 root root        4096 Jan  1  1970 885m10s69khmp4j4frn9cll931vrjbw5-davinci-resolve-18.6.4
-r--r--r--    2 root root        3213 Jan  1  1970 akcfwrgsy4fjpmlgshhsh5f6ppn3vkmz-davinci-resolve-18.6.4.drv
-r-xr-xr-x    2 root root        4421 Jan  1  1970 c9mnp756diyja64nxxx3ghaa37zxrvfr-davinci-resolve-18.6.4-bwrap
-r--r--r--    2 root root       20532 Jan  1  1970 ccn2l3aimj1xpxycbakj9kk39zi5v6a3-davinci-resolve-18.6.4-usr-target.drv
-r--r--r--    2 root root        2422 Jan  1  1970 dvdvw7v9ky77skd8319v6pjw49xdvvx1-davinci-resolve-18.6.4-init.drv
dr-xr-xr-x    3 root root        4096 Jan  1  1970 la3qxi0sjbwc2m5pmdb68n0l7pv9nxf5-davinci-resolve-18.6.4-chrootenv-etc
-r-xr-xr-x    2 root root         471 Jan  1  1970 px4d8lrbb7v9vahbkmpzkjgxjhmf2r48-davinci-resolve-18.6.4-init
dr-xr-xr-x    3 root root        4096 Jan  1  1970 q65k5vbpcgzkds144hn09rsqn0bvxq5j-davinci-resolve-18.6.4
-r--r--r--    2 root root        2761 Jan  1  1970 s6gc9350xc1qv72vq19q5hh1crd9m9if-davinci-resolve-18.6.4-fhs.drv
-r--r--r--    2 root root        1778 Jan  1  1970 sa7vkwfb0f0cvhzrc7vvfj2jrwj0a7h8-davinci-resolve-18.6.4-chrootenv-etc.drv
-r--r--r--    2 root root        6937 Jan  1  1970 yk52s9mfpv3j0sl84wmapvd45x0zidaq-davinci-resolve-18.6.4-bwrap.drv
-r--r--r--    2 root root        1708 Jan  1  1970 zf7a2izm2phc9ishz4ryrxhfnp021rr8-davinci-resolve-18.6.4.drv
```

### Notify maintainers
Notification sent to: @amarshall (Latest commit)
Maintainer from [search.nixos.org](https://search.nixos.org/): "Joshua Campbell" (No GitHub acc. associated?)

### Metadata
```console
[hwn@Nexus:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.8, NixOS, 23.11 (Tapir), 23.11.20231231.32f6357`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos-23.05"`
 - channels(hwn): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
 ```

### Related Issues & PRs

- [PR #255577](https://github.com/NixOS/nixpkgs/pull/255577) Note: Utilizing `env NIXPKGS_ALLOW_UNFREE=1 nix run --impure 'github:NixOS/nixpkgs?ref=pull/255577/head#davinci-resolve-studio' won't resolve the issue either.
- The directory `~/.local/share/DaVinciResolve/license` mentioned in the pull-request above doesn't exist on my system. Even creating it manually doesn't alleviate the error.

- Discussions on the matrix channel highlighted similar behavior across different users, remaining unresolved despite attempted solutions.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/278284
