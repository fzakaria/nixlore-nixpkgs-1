From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] wv2: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 12:20:36 +0000
Message-ID: <601308.patch.b631d1494519@nixpkgs.nixlore.dev>
In-Reply-To: <601308@nixpkgs.nixlore.dev>
References: <601308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601308/commits/b631d14945193b73128a171e9d121015578b4423
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wv/wv2/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/wv/wv2/package.nix b/pkgs/by-name/wv/wv2/package.nix
index 51cd6f488d27..dec8dc75d1bb 100644
--- a/pkgs/by-name/wv/wv2/package.nix
+++ b/pkgs/by-name/wv/wv2/package.nix
@@ -32,6 +32,9 @@ stdenv.mkDerivation (finalAttrs: {
     export NIX_LDFLAGS+=" $(pkg-config gobject-2.0 --libs)"
   '';
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     cmake
     pkg-config
@@ -50,6 +53,11 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail "cmake_minimum_required(VERSION 2.6)" "cmake_minimum_required(VERSION 3.10)"
   '';
 
+  # wv2-config runs on the build platform
+  postFixup = ''
+    patchShebangs --build $out/bin/wv2-config
+  '';
+
   meta = {
     description = "Excellent MS Word filter lib, used in most Office suites";
     mainProgram = "wv2-config";
