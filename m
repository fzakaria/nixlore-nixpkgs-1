From: "Fernando Rodrigues" <alpha@sigmasquadron.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] xen: rename xen-light to xen-slim
Date: Thu, 04 Jul 2024 22:39:31 +0000
Message-ID: <324693.patch.3e1ca12243de@nixpkgs.nixlore.dev>
In-Reply-To: <324693@nixpkgs.nixlore.dev>
References: <324693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324693/commits/3e1ca12243de0037d87c2570f659e3e120ce759c
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

xen-light was dropped in favour of xen and xen-slim

Signed-off-by: Fernando Rodrigues <alpha@sigmasquadron.net>
Reviewed-by: Matei Dibu <contact@mateidibu.dev>
---
 pkgs/tools/virtualization/xen-guest-agent/default.nix | 10 +++++-----
 pkgs/top-level/aliases.nix                            |  1 +
 2 files changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/tools/virtualization/xen-guest-agent/default.nix b/pkgs/tools/virtualization/xen-guest-agent/default.nix
index 2ddbbe45955a..1b9f637bf61a 100644
--- a/pkgs/tools/virtualization/xen-guest-agent/default.nix
+++ b/pkgs/tools/virtualization/xen-guest-agent/default.nix
@@ -3,7 +3,7 @@
   fetchFromGitLab,
   rustPlatform,
   llvmPackages,
-  xen-light,
+  xen-slim,
 }:
 rustPlatform.buildRustPackage rec {
   pname = "xen-guest-agent";
@@ -20,14 +20,14 @@ rustPlatform.buildRustPackage rec {
 
   env = {
     LIBCLANG_PATH = "${llvmPackages.libclang.lib}/lib";
-    BINDGEN_EXTRA_CLANG_ARGS = "-isystem ${xen-light}/include";
-    RUSTFLAGS = "-L ${xen-light}/lib";
+    BINDGEN_EXTRA_CLANG_ARGS = "-isystem ${xen-slim.dev}/include";
+    RUSTFLAGS = "-L ${xen-slim.out}/lib";
   };
 
-  nativeBuildInputs = [llvmPackages.clang xen-light];
+  nativeBuildInputs = [llvmPackages.clang xen-slim.out];
 
   postFixup = ''
-    patchelf $out/bin/xen-guest-agent --add-rpath ${xen-light}/lib
+    patchelf $out/bin/xen-guest-agent --add-rpath ${xen-slim.out}/lib
   '';
 
   meta = with lib; {
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 4aeafb857599..5f2971ac6bd1 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1538,6 +1538,7 @@ mapAliases ({
   xcbuild6Hook = throw "'xcbuild6Hook has been renamed to/replaced by 'xcbuildHook'"; # Added 2023-12-10
   xcodebuild6 = throw "'xcodebuild6' has been renamed to/replaced by 'xcodebuild'"; # Added 2023-12-10
   xdg_utils = xdg-utils; # Added 2021-02-01
+  xen-light = throw "'xen-light' has been renamed to/replaced by 'xen-slim'"; # Added 2024-06-30
   xineLib = xine-lib; # Added 2021-04-27
   xineUI = xine-ui; # Added 2021-04-27
   xmlada = gnatPackages.xmlada; # Added 2024-02-25
