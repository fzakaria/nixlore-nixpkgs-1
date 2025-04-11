From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] wget2: add versionCheckHook
Date: Fri, 11 Apr 2025 05:13:43 +0000
Message-ID: <397868.patch.82327f0a42c0@nixpkgs.nixlore.dev>
In-Reply-To: <397868@nixpkgs.nixlore.dev>
References: <397868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397868/commits/82327f0a42c04d305bc54dabc060eb5d1a2ff315
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wg/wget2/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/wg/wget2/package.nix b/pkgs/by-name/wg/wget2/package.nix
index f7886a0bf144..c99b96b76424 100644
--- a/pkgs/by-name/wg/wget2/package.nix
+++ b/pkgs/by-name/wg/wget2/package.nix
@@ -24,6 +24,7 @@
   xz,
   zlib,
   zstd,
+  versionCheckHook,
 }:
 
 stdenv.mkDerivation rec {
@@ -97,6 +98,13 @@ stdenv.mkDerivation rec {
     (lib.withFeatureAs sslSupport "ssl" "openssl")
   ];
 
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  doInstallCheck = true;
+  versionCheckProgram = "${placeholder "out"}/bin/${meta.mainProgram}";
+  versionCheckProgramArg = "--version";
+
   meta = with lib; {
     description = "Successor of GNU Wget, a file and recursive website downloader";
     longDescription = ''
