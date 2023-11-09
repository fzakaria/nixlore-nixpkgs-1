From: "michaelCTS" <michaelCTS@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: turbovnc: window manager option doesn't work
Date: Thu, 09 Nov 2023 12:38:52 +0000
Message-ID: <266459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/266459
X-GitHub-Login: michaelCTS
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

When calling turbovnc with a window manager name, it will always start with TWM, regardless of the name provided.

### Steps To Reproduce
Steps to reproduce the behavior:

1. install icewm or put it in the path
1. start turbovnc `vncserver -wm icewm`
1. connect client to vnc session

### Expected behavior

The window manager used should be the one specified in the configuration or through the command line.

### Screenshots

![desktop session](https://github.com/NixOS/nixpkgs/assets/132582212/b7661737-b016-46b7-9628-48ddce0740fa)


### Additional context

The problem stems from the default startup script looking in `/usr/share/xsessions/` for `.desktop` files in the format `$wm-session.desktop`. `-wm` can be passed a path to a `.desktop` file, but the default startup script promptly extracts the session name from the path and searches in `/usr/share/xsessions/`.

This applies to other VNC solutions as well.

A workaround is documented in the [wiki](https://nixos.wiki/wiki/Remote_Desktop#Desktop_session) by using `-xstartup`.

### Notify maintainers

@nh2

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.133+, Ubuntu, 20.04.6 LTS (Focal Fossa), nobuild`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/home/user/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/266459
