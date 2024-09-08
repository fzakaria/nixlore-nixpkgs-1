From: "AndreGilerson" <AndreGilerson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Orca-slicer 2.1.1 fails to start
Date: Sun, 08 Sep 2024 21:04:32 +0000
Message-ID: <340599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/340599
X-GitHub-Login: AndreGilerson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When trying to launch orca-slicer i crashed with the following log output:

```
[2024-09-08 22:49:34.848082] [0x00007fedba532840] [trace]   Initializing StaticPrintConfigs
add font of HarmonyOS_Sans_SC_Bold returns 1
add font of HarmonyOS_Sans_SC_Regular returns 1
add font of NanumGothic-Regular returns 1
add font of NanumGothic-Bold returns 1

(orca-slicer:23113): GLib-GObject-CRITICAL **: 22:49:34.867: invalid (NULL) pointer instance

(orca-slicer:23113): GLib-GObject-CRITICAL **: 22:49:34.867: g_signal_handlers_disconnect_matched: assertion 'G_TYPE_CHECK_INSTANCE (instance)' failed

```

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install orca-slicer via nixpkgs 
```
environment.systemPackages = with pkgs; [
...
    orca-slicer
...
  ];
```
3. Launch orca-slicer from terminal

### Expected behavior
orca-slicer launching successfully


### Additional context
Nixos 24.05 with hyprland. Running this [flake](https://github.com/ovlach/nix-orca-slicer) has the same problem

### Notify maintainers
@zhaofengli, @ovlach, @pinpox 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[andre@nixos:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.48, NixOS, 24.05 (Uakari), 24.05.20240903.6f6c45b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - nixpkgs: `/nix/store/65xpqkz92d9j7k5ric4z8lzhiigxsfbg-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/340599
