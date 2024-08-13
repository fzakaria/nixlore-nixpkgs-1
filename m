From: "DontEatOreo" <57304299+DontEatOreo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 011/100] undmg: 1.1.0 -> 1.1.0-unstable-2024-08-02
Date: Tue, 13 Aug 2024 16:03:40 +0000
Message-ID: <334423.patch.be2df9d728c8@nixpkgs.nixlore.dev>
In-Reply-To: <334423@nixpkgs.nixlore.dev>
References: <334423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334423/commits/be2df9d728c8c193aace15d08ea0abe547f50741
X-GitHub-Login: Gordon-BP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/matthewbauer/undmg/compare/v1.1.0...0d92602b694f810fa4b137d87c743f345b303a14
(cherry picked from commit dcd8a19b7c8734e15f90252729810de02daef25e)
---
 pkgs/tools/archivers/undmg/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/archivers/undmg/default.nix b/pkgs/tools/archivers/undmg/default.nix
index 4d6127826a0f..a2b0bf006c83 100644
--- a/pkgs/tools/archivers/undmg/default.nix
+++ b/pkgs/tools/archivers/undmg/default.nix
@@ -5,18 +5,19 @@
   zlib,
   bzip2,
   lzfse,
+  xz,
   pkg-config,
 }:
 
-stdenv.mkDerivation rec {
-  version = "1.1.0";
+stdenv.mkDerivation {
   pname = "undmg";
+  version = "1.1.0-unstable-2024-08-02";
 
   src = fetchFromGitHub {
     owner = "matthewbauer";
     repo = "undmg";
-    rev = "v${version}";
-    sha256 = "0rb4h89jrl04vwf6p679ipa4mp95hzmc1ca11wqbanv3xd1kcpxm";
+    rev = "0d92602b694f810fa4b137d87c743f345b303a14";
+    hash = "sha256-eLxI3enf8EAgQePXvWxw8kOMr7KP2Q1Rsxy++v16zQI=";
   };
 
   nativeBuildInputs = [ pkg-config ];
@@ -25,6 +26,7 @@ stdenv.mkDerivation rec {
     zlib
     bzip2
     lzfse
+    xz
   ];
 
   setupHook = ./setup-hook.sh;
