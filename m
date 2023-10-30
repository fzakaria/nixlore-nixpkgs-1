From: =?utf-8?q?Maciej_Kr=C3=BCger?= <mkg20001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/lxd-container: add /run to squashfs
Date: Mon, 30 Oct 2023 01:08:17 +0000
Message-ID: <264276.patch.d788b205d3c8@nixpkgs.nixlore.dev>
In-Reply-To: <264276@nixpkgs.nixlore.dev>
References: <264276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264276/commits/d788b205d3c81335a3aab550e89c69532cf6e3c2
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without /run the system won't boot with the following error:

```
To detach from the console, press: <ctrl>+a q
setting up /etc...
ln: failed to create symbolic link '/run/current-system': No such file or directory
ln: failed to create symbolic link '/run/booted-system': No such file or directory
error: getting status of '/run/current-system': No such file or directory
starting systemd...
/sbin/init: line 146: /run/current-system/systemd/lib/systemd/systemd: No such file or directory
Error: write /dev/pts/ptmx: file already closed
```

Creating it fixes the error

I'm not entierly sure if this is an lxd error or if nix is actually supposed to create /run if it doesn't exist
---
 nixos/modules/virtualisation/lxc-container.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/virtualisation/lxc-container.nix b/nixos/modules/virtualisation/lxc-container.nix
index 61d7c4cb73fe..ddac15283762 100644
--- a/nixos/modules/virtualisation/lxc-container.nix
+++ b/nixos/modules/virtualisation/lxc-container.nix
@@ -76,6 +76,7 @@ in {
         "/sbin/init s 0555 0 0 ${config.system.build.toplevel}/init"
         "/dev d 0755 0 0"
         "/proc d 0555 0 0"
+        "/run d 0755 0 0"
         "/sys d 0555 0 0"
       ];
     };
