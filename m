From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cjs: fix cross compilation, set strictDeps
Date: Sat, 27 Jul 2024 19:48:01 +0000
Message-ID: <330494.patch.5ad533f218c6@nixpkgs.nixlore.dev>
In-Reply-To: <330494@nixpkgs.nixlore.dev>
References: <330494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330494/commits/5ad533f218c6c293cbd7f3df807a6aa5dbeba572
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cj/cjs/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/cj/cjs/package.nix b/pkgs/by-name/cj/cjs/package.nix
index bb7ab672dbf0..867b6941d5ae 100644
--- a/pkgs/by-name/cj/cjs/package.nix
+++ b/pkgs/by-name/cj/cjs/package.nix
@@ -29,6 +29,8 @@ stdenv.mkDerivation rec {
 
   outputs = [ "out" "dev" ];
 
+  strictDeps = true;
+
   nativeBuildInputs = [
     meson
     ninja
@@ -56,6 +58,10 @@ stdenv.mkDerivation rec {
     "-Dprofiler=disabled"
   ];
 
+  postPatch = ''
+    patchShebangs --build build/choose-tests-locale.sh
+  '';
+
   meta = with lib; {
     homepage = "https://github.com/linuxmint/cjs";
     description = "JavaScript bindings for Cinnamon";
