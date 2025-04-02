From: "Jade Lovelace" <jadel@mercury.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rr: 5.8.0 -> 5.9.0
Date: Wed, 02 Apr 2025 20:13:56 +0000
Message-ID: <395584.patch.9798dad2afac@nixpkgs.nixlore.dev>
In-Reply-To: <395584@nixpkgs.nixlore.dev>
References: <395584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395584/commits/9798dad2afacacb4cfdce8dfed1493e3d4c08457
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/analysis/rr/default.nix | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/analysis/rr/default.nix b/pkgs/development/tools/analysis/rr/default.nix
index 3c10f4cc5716..eade75043d16 100644
--- a/pkgs/development/tools/analysis/rr/default.nix
+++ b/pkgs/development/tools/analysis/rr/default.nix
@@ -8,22 +8,24 @@
   gdb,
   libpfm,
   makeWrapper,
+  nix-update-script,
   pkg-config,
   procps,
   python3,
   which,
   zlib,
+  zstd,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
-  version = "5.8.0";
+  version = "5.9.0";
   pname = "rr";
 
   src = fetchFromGitHub {
-    owner = "mozilla";
+    owner = "rr-debugger";
     repo = "rr";
     rev = finalAttrs.version;
-    hash = "sha256-FudAAkWIe6gv4NYFoe9E0hlgTM70lymBE5Fw/vbehps=";
+    hash = "sha256-o+HXrgGXdsvjlNh70qsXRtp2yXOiZIT30ejfs1KEaqE=";
   };
 
   postPatch = ''
@@ -62,6 +64,7 @@ stdenv.mkDerivation (finalAttrs: {
     procps
     python3
     zlib
+    zstd
   ];
 
   cmakeFlags = [
@@ -85,6 +88,8 @@ stdenv.mkDerivation (finalAttrs: {
       --prefix PATH ":" "${lib.makeBinPath [ gdb ]}";
   '';
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     homepage = "https://rr-project.org/";
     description = "Records nondeterministic executions and debugs them deterministically";
@@ -102,6 +107,7 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [
       pierron
       thoughtpolice
+      lf-
     ];
     platforms = [
       "aarch64-linux"
