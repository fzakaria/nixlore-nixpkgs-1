From: "hakan-demirli" <hakan-demirli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cloudflare-warp: add services.cloudflare-warp.taskbar
Date: Wed, 26 Feb 2025 18:51:29 +0000
Message-ID: <385352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/385352
X-GitHub-Login: hakan-demirli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cloudflare-warp service automatically creates `warp-taskbar` service which can be stopped manually via:
```
systemctl --user stop warp-taskbar
```
The taskbar service is not essential for warp to work. I propose adding `taskbar` subfield that disables the service.

```nix
  services.cloudflare-warp = {
    enable = true;
    package = pkgs.cloudflare-warp;
    taskbar = false;
  };
```

     

cc: @devpikachu @marcusramberg

---
GitHub: https://github.com/NixOS/nixpkgs/issues/385352
