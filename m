From: "Zeor-Xain" <Zeor-Xain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xrdp: Type of services.xrdp.port
Date: Thu, 27 Feb 2025 02:28:35 +0000
Message-ID: <385448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/385448
X-GitHub-Login: Zeor-Xain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

About `services.xrdp.port` option type.

Derivation of `xrdp` specifies the `port` option as `types.port` in [line 62](https://github.com/NixOS/nixpkgs/blob/5d7db4668d7a0c6cc5fc8cf6ef33b008b2b1ed8b/nixos/modules/services/networking/xrdp.nix#L62).

Documentation of `xrdp` (found in `/etc/xrdp/xrdp.ini`) indicates some examples of ports of different types:
```
; Examples:
; port=vsock://-1:3389
; port=unix://./tmp/xrdp.socket
; port=tcp://.:3389 127.0.0.1:3389
; port=tcp://:3389 *:3389
; port=tcp://:3389 192.168.1.1:3389
; port=tcp6://.:3389 ::1:3389
; port=tcp6://:3389 *:3389
; port=tcp6://{}:3389 {FC00:0:0:0:0:0:0:1}:3389
; port=vsock://:
port=3389
```

The `types.port` does not allow to use `port=vsock://-1:3389`, for example.

**pkgs Info:**
- system: "x86_64-linux"
- host os: Linux 6.6.74, NixOS, 24.11 (Vicuna), 24.11.713895.666e1b3f09c2
- multi-user?: yes
- sandbox: yes
- version: nix-env (Nix) 2.24.12
- nixpkgs: /nix/var/nix/profiles/per-user/root/channels/nixos

**nixos info:**
24.11.713895.666e1b3f09c2 (Vicuna)

cc: @chvp @lucasew

---
GitHub: https://github.com/NixOS/nixpkgs/issues/385448
