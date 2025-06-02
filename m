From: "Nicky Mouha" <nmouha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] yt-dlp: fix impersonation with curl-cffi
Date: Mon, 02 Jun 2025 21:58:30 +0000
Message-ID: <413385.patch.e45db24aedf8@nixpkgs.nixlore.dev>
In-Reply-To: <413385@nixpkgs.nixlore.dev>
References: <413385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413385/commits/e45db24aedf81d92662e154fac90346a76087152
X-GitHub-Login: nmouha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #402179
---
 pkgs/by-name/yt/yt-dlp/package.nix | 20 +++++++++++++++++++-
 1 file changed, 19 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/yt/yt-dlp/package.nix b/pkgs/by-name/yt/yt-dlp/package.nix
index 40c5e97d731b..bf6a874fda2a 100644
--- a/pkgs/by-name/yt/yt-dlp/package.nix
+++ b/pkgs/by-name/yt/yt-dlp/package.nix
@@ -10,6 +10,9 @@
   rtmpSupport ? true,
   withAlias ? false, # Provides bin/youtube-dl for backcompat
   update-python-libraries,
+  stdenv,
+  fetchurl,
+  autoPatchelfHook,
 }:
 
 python3Packages.buildPythonApplication rec {
@@ -43,7 +46,22 @@ python3Packages.buildPythonApplication rec {
       urllib3
       websockets
     ];
-    curl-cffi = [ python3Packages.curl-cffi ];
+    curl-cffi = [
+      (if stdenv.hostPlatform.system == "x86_64-linux" then
+        python3Packages.curl-cffi.overridePythonAttrs (old: rec {
+          version = "0.11.1";
+          src = fetchurl {
+            url = "https://github.com/lexiforest/curl_cffi/releases/download/v${version}/curl_cffi-${version}-cp39-abi3-manylinux_2_17_x86_64.manylinux2014_x86_64.whl";
+            hash = "sha256-xpJyktXsFDbaW/JUseuV6R3m5ck6HSpwWjVgLG7dBiY=";
+          };
+          buildInputs = [ stdenv.cc.cc.lib ];
+          nativeBuildInputs = [ stdenv.cc.cc.lib autoPatchelfHook ];
+          meta.sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+      })
+      else
+        lib.warn "Currently, yt-dlp only supports curl-cffi on x86_64-linux."
+        "")
+    ];
     secretstorage = with python3Packages; [
       cffi
       secretstorage
