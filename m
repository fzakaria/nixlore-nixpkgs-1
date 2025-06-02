From: "Nicky Mouha" <nmouha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] yt-dlp: fix impersonation with curl-cffi
Date: Mon, 02 Jun 2025 21:58:33 +0000
Message-ID: <413385.patch.94f4fbf85741@nixpkgs.nixlore.dev>
In-Reply-To: <413385@nixpkgs.nixlore.dev>
References: <413385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413385/commits/94f4fbf85741cd6134e77d48135a93791609221c
X-GitHub-Login: nmouha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/yt/yt-dlp/package.nix | 53 +++++++++++++++++-------------
 1 file changed, 31 insertions(+), 22 deletions(-)

diff --git a/pkgs/by-name/yt/yt-dlp/package.nix b/pkgs/by-name/yt/yt-dlp/package.nix
index 2ec50e836e43..0a6bd6bb3571 100644
--- a/pkgs/by-name/yt/yt-dlp/package.nix
+++ b/pkgs/by-name/yt/yt-dlp/package.nix
@@ -20,13 +20,13 @@ python3Packages.buildPythonApplication rec {
   # The websites yt-dlp deals with are a very moving target. That means that
   # downloads break constantly. Because of that, updates should always be backported
   # to the latest stable release.
-  version = "2025.5.22";
+  version = "2025.6.9";
   pyproject = true;
 
   src = fetchPypi {
     inherit version;
     pname = "yt_dlp";
-    hash = "sha256-6nOFTF2rwSTymjWo+um8XUIu8yMb6+6ivfqCrBkanCk=";
+    hash = "sha256-dR9To7YTU1Ir+AX6MLvL0WZmEmU345cG6rT4w2jxEaw=";
   };
 
   build-system = with python3Packages; [
@@ -47,28 +47,37 @@ python3Packages.buildPythonApplication rec {
       websockets
     ];
     curl-cffi = [
-      (
-        if stdenv.hostPlatform.system == "x86_64-linux" then
-          python3Packages.curl-cffi.overridePythonAttrs (old: rec {
-            version = "0.11.1";
-            src = fetchurl {
+      (python3Packages.buildPythonPackage rec {
+        pname = "curl-cffi";
+        version = "0.11.3";
+        src =
+          {
+            x86_64-linux = fetchurl {
               url = "https://github.com/lexiforest/curl_cffi/releases/download/v${version}/curl_cffi-${version}-cp39-abi3-manylinux_2_17_x86_64.manylinux2014_x86_64.whl";
-              hash = "sha256-xpJyktXsFDbaW/JUseuV6R3m5ck6HSpwWjVgLG7dBiY=";
+              hash = "sha256-6DBlvIm2clpNcrr688vd31a7TwFLxjvnP4fxs5A/0K4=";
             };
-            pyproject = null;
-            format = "wheel";
-            patches = [ ];
-            buildInputs = [ stdenv.cc.cc.lib ];
-            nativeBuildInputs = [
-              stdenv.cc.cc.lib
-              autoPatchelfHook
-            ];
-            meta.sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
-          })
-        else
-          # NOTE: Currently, yt-dlp only supports curl-cffi on x86_64-linux.
-          ""
-      )
+            aarch64-linux = fetchurl {
+              url = "https://github.com/lexiforest/curl_cffi/releases/download/v${version}/curl_cffi-${version}-cp39-abi3-manylinux_2_17_aarch64.manylinux2014_aarch64.whl";
+              hash = "sha256-4DWSoS4ozEPYGAcTsmuPv/4IydJqzp2qKHpQBZDUKVs=";
+            };
+            x86_64-darwin = fetchurl {
+              url = "https://github.com/lexiforest/curl_cffi/releases/download/v${version}/curl_cffi-${version}-cp39-abi3-macosx_10_9_x86_64.whl";
+              hash = "sha256-+1vewabDcXq0lFv6lahNGSOa6Uy34dE4in5usvsuMO4=";
+            };
+            aarch64-darwin = fetchurl {
+              url = "https://github.com/lexiforest/curl_cffi/releases/download/v${version}/curl_cffi-${version}-cp39-abi3-macosx_11_0_arm64.whl";
+              hash = "sha256-C6M89UhqAY/6EIJNTZQfdse9kP4oDgHBTxVqLuDs+Nw=";
+            };
+          }
+          ."${stdenv.hostPlatform.system}"
+            or (throw "Unsupported system for ${pname}: ${stdenv.hostPlatform.system}");
+        format = "wheel";
+        buildInputs = [ stdenv.cc.cc.lib ];
+        nativeBuildInputs = [
+          stdenv.cc.cc.lib
+          autoPatchelfHook
+        ];
+      })
     ];
     secretstorage = with python3Packages; [
       cffi
