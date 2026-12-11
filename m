From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] x11spice: enable strictDeps and structuredAttrs
Date: Fri, 11 Dec 2026 20:26:58 +0000
Message-ID: <601013.patch.74ec7a219166@nixpkgs.nixlore.dev>
In-Reply-To: <601013@nixpkgs.nixlore.dev>
References: <601013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601013/commits/74ec7a2191668c5f6c836c910f741b2175d319dc
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/x1/x11spice/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/x1/x11spice/package.nix b/pkgs/by-name/x1/x11spice/package.nix
index 9dd2f88db283..ffcb1be34baf 100644
--- a/pkgs/by-name/x1/x11spice/package.nix
+++ b/pkgs/by-name/x1/x11spice/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitLab,
   autoreconfHook,
+  bashNonInteractive,
   pkg-config,
   libxcb-util,
   util-macros,
@@ -24,15 +25,19 @@ stdenv.mkDerivation {
     hash = "sha256-6N0eIKBMSLdn6R0cr4+wgANsOMybI/xSgQzbTUKPRW0=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     autoreconfHook
     pkg-config
+    util-macros
   ];
 
   buildInputs = [
+    bashNonInteractive # Shebangs of x11spice_connected_gnome and x11spice_disconnected_gnome
     libxcb
     libxcb-util
-    util-macros
     gtk3
     spice
     spice-protocol
