From: "Arian van Putten" <arian.vanputten@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/binfmt: fix race condition between systemd-tmpfiles and systemd-binfmt
Date: Wed, 13 Mar 2024 20:30:30 +0000
Message-ID: <295709.patch.49d5c9db5e4b@nixpkgs.nixlore.dev>
In-Reply-To: <295709@nixpkgs.nixlore.dev>
References: <295709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295709/commits/49d5c9db5e4b288e5f7cbd2b36a3961b5b16e85e
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We need to make sure systemd-tmpfiles-setup.service ran before we
start systemd-binft.service. Otherwise it might fail to start
due to non-existant files

Fixes #295365

(cherry picked from commit 16526f454fe534a809b3a0e4713c7fa70accb812)
---
 nixos/modules/system/boot/binfmt.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/system/boot/binfmt.nix b/nixos/modules/system/boot/binfmt.nix
index d16152ab9dec..e365b78057fd 100644
--- a/nixos/modules/system/boot/binfmt.nix
+++ b/nixos/modules/system/boot/binfmt.nix
@@ -331,6 +331,7 @@ in {
           "proc-sys-fs-binfmt_misc.mount"
           "systemd-binfmt.service"
         ];
+        services.systemd-binfmt.after = [ "systemd-tmpfiles-setup.service" ];
         services.systemd-binfmt.restartTriggers = [ (builtins.toJSON config.boot.binfmt.registrations) ];
       })
     ];
