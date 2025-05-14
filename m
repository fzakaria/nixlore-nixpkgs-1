From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] pantheon.elementary-dock: 8.0.2 -> 8.1.1
Date: Wed, 14 May 2025 14:25:15 +0000
Message-ID: <407033.patch.c8243d58592c@nixpkgs.nixlore.dev>
In-Reply-To: <407033@nixpkgs.nixlore.dev>
References: <407033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407033/commits/c8243d58592ceed70412fc316d7da3eae8c48f48
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/elementary/dock/compare/8.0.2...8.1.1
---
 pkgs/desktops/pantheon/apps/elementary-dock/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/desktops/pantheon/apps/elementary-dock/default.nix b/pkgs/desktops/pantheon/apps/elementary-dock/default.nix
index ceae7fc7decf..40cae8d9d62e 100644
--- a/pkgs/desktops/pantheon/apps/elementary-dock/default.nix
+++ b/pkgs/desktops/pantheon/apps/elementary-dock/default.nix
@@ -18,7 +18,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "elementary-dock";
-  version = "8.0.2";
+  version = "8.1.1";
 
   outputs = [
     "out"
@@ -29,7 +29,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "elementary";
     repo = "dock";
     rev = finalAttrs.version;
-    hash = "sha256-bixNYpPdWU2FndiCPX7SxNTz2MEttRuj35NaWn3GJrI=";
+    hash = "sha256-Z6Y/UR6B4tygmetfZq5sOyn5nfq8+CmuR3NpegzCyo8=";
   };
 
   depsBuildBuild = [ pkg-config ];
@@ -51,6 +51,10 @@ stdenv.mkDerivation (finalAttrs: {
     wayland
   ];
 
+  # Fix building with GCC 14
+  # https://github.com/elementary/dock/issues/418
+  env.NIX_CFLAGS_COMPILE = "-Wno-error=int-conversion";
+
   passthru = {
     updateScript = nix-update-script { };
   };
