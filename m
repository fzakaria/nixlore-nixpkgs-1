From: "Daniel Glinka" <dgl@degit.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gf: 0-unstable-2025-02-04 -> 0-unstable-2025-04-11; bump to latest version
Date: Tue, 29 Apr 2025 20:45:28 +0000
Message-ID: <402904.patch.7a6fb80e6df1@nixpkgs.nixlore.dev>
In-Reply-To: <402904@nixpkgs.nixlore.dev>
References: <402904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402904/commits/7a6fb80e6df1f24203a6299c037c6c5ac6408477
X-GitHub-Login: 0xd61
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gf/gf/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gf/gf/package.nix b/pkgs/by-name/gf/gf/package.nix
index ec50399ac3bc..8ee246edd7bb 100644
--- a/pkgs/by-name/gf/gf/package.nix
+++ b/pkgs/by-name/gf/gf/package.nix
@@ -7,6 +7,7 @@
   pkg-config,
   gdb,
   freetype,
+  nix-update-script,
   freetypeSupport ? true,
   withExtensions ? true,
   extraFlags ? "",
@@ -15,13 +16,13 @@
 
 stdenv.mkDerivation {
   pname = "gf";
-  version = "0-unstable-2025-02-04";
+  version = "0-unstable-2025-04-11";
 
   src = fetchFromGitHub {
     repo = "gf";
     owner = "nakst";
-    rev = "9c1686439f97ae6e1ca8f1fb785b545303adfebc";
-    hash = "sha256-0uABsjAVn+wAN8hMkM38CepSV4gYtIL0WHDq25TohZ0=";
+    rev = "162249220bde1c9fef7d87f8bb9128be9323d93f";
+    hash = "sha256-wP8ELlqtMwYv6/jQzKahaX7vlMKLUBgxm5Io49tphsM=";
   };
 
   nativeBuildInputs = [
@@ -67,6 +68,8 @@ stdenv.mkDerivation {
     wrapProgram $out/bin/gf2 --prefix PATH : ${lib.makeBinPath [ gdb ]}
   '';
 
+  passthru.updateScript = nix-update-script { extraArgs = lib.singleton "--version=branch"; };
+
   meta = with lib; {
     description = "GDB Frontend";
     homepage = "https://github.com/nakst/gf";
