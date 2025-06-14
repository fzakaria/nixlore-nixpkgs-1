From: "deng232" <deng232@purdue.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/29] 2.2.3 drop capabilities inheritance due to wrapper raise caps to ambient set and inheritable
Date: Sat, 14 Jun 2025 02:01:23 +0000
Message-ID: <416571.patch.33d0758b29c6@nixpkgs.nixlore.dev>
In-Reply-To: <416571@nixpkgs.nixlore.dev>
References: <416571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416571/commits/33d0758b29c6d256db76db4d8e7756295625c1e8
X-GitHub-Login: deng232
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/proxy-ns.nix | 2 +-
 pkgs/by-name/pr/proxy-ns/package.nix           | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/networking/proxy-ns.nix b/nixos/modules/services/networking/proxy-ns.nix
index bd81638748f4..22b6803fcb07 100644
--- a/nixos/modules/services/networking/proxy-ns.nix
+++ b/nixos/modules/services/networking/proxy-ns.nix
@@ -59,7 +59,7 @@ in
       source = "${cfg.package}/bin/proxy-ns";
       owner = "root";
       group = "root";
-      capabilities = "cap_net_bind_service,cap_fowner,cap_chown,cap_sys_chroot,cap_sys_admin,cap_net_admin=ep";
+      capabilities = "cap_sys_admin,cap_net_admin,cap_net_bind_service,cap_sys_chroot,cap_chown=ep";
     };
   };
 }
diff --git a/pkgs/by-name/pr/proxy-ns/package.nix b/pkgs/by-name/pr/proxy-ns/package.nix
index 6b32be1d931c..6b36f599c23d 100644
--- a/pkgs/by-name/pr/proxy-ns/package.nix
+++ b/pkgs/by-name/pr/proxy-ns/package.nix
@@ -7,7 +7,7 @@
 let
   proxyns = buildGoModule rec {
     name = "proxy-ns";
-    version = "2.2.2";
+    version = "2.2.3";
     vendorHash = null;
     src = fetchFromGitHub {
       owner = "OkamiW";
