From: "breakds" <breakds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: The `rerun` binary from `rerun-sdk` fail to start the standalone viewer and the web viewer
Date: Tue, 11 Jun 2024 23:45:27 +0000
Message-ID: <319165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/319165
X-GitHub-Login: breakds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

On 24.05, I was able to use the binary `rerun` from `pkgs.rerun` to start rerun with or without `--web-viewer`.
```console
$ rerun --web-viewer /path/to/my.rrd
```
```console
$ rerun /path/to/my.rrd
```
Both commands above works.

The python package [rerun-sdk](https://github.com/NixOS/nixpkgs/blob/nixos-24.05/pkgs/development/python-modules/rerun-sdk/default.nix) provides a `rerun` binary as well. However, this binary cannot start the viewer in either way:
```console
$ rerun --web-viewer /path/to/my.rrd
[2024-06-11T23:26:52Z INFO  re_data_source::load_file] Loading "/home/breakds/tmp/aloha_sim_transfer/lerobot_aloha_sim_transfer_cube_human_episode_0.rrd"…
Traceback (most recent call last):
  File "/nix/store/jfsqj2gybc4rc1b9lyrfgbxv81p48z0s-python3.11-rerun-sdk-0.13.0/bin/.rerun-wrapped", line 9, in <module>
    sys.exit(main())
             ^^^^^^
RuntimeError: Can't host web-viewer - rerun was not compiled with the 'web_viewer' feature
```
```console
$ rerun /path/to/my.rrd
[2024-06-11T23:38:52Z INFO  re_data_source::load_file] Loading "/home/breakds/tmp/aloha_sim_transfer/lerobot_aloha_sim_transfer_cube_human_episode_0.rrd"…
Traceback (most recent call last):
  File "/nix/store/jfsqj2gybc4rc1b9lyrfgbxv81p48z0s-python3.11-rerun-sdk-0.13.0/bin/.rerun-wrapped", line 9, in <module>
    sys.exit(main())
             ^^^^^^
RuntimeError: winit EventLoopError: the requested operation is not supported by Winit -> the requested operation is not supported by Winit
```
### Steps To Reproduce
```nix
# This will not work
let python-env = pkgs.python3.withPackages (pyPkgs: with pyPkgs; [
          rerun-sdk
        ]);

        name = "myproject";
      in pkgs.mkShell {
        inherit name;

        packages = [
          python-env
        ];
      };
```
```nix
# This works
let name = "myproject";
      in pkgs.mkShell {
        inherit name;

        packages = [
          pkgs.rerun
        ];
      };
```
### Expected behavior

The `rerun` binary from both the standard package `pkgs.rerun` and `python3Packages.rerun-sdk` should both work as expected.

### Notify maintainers

@SomeoneSerge Forgive me if I am notifying the wrong maintainer.

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.81, NixOS, 23.11 (Tapir), 23.11.20240308.2be119a`

 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/319165
