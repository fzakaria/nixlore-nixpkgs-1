From: "Robin Appelman" <robin@icewind.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] single-file-cli: remove chromedriver from nativeCheckInputs
Date: Mon, 02 Sep 2024 17:26:04 +0000
Message-ID: <339062.patch.0a5e4d166680@nixpkgs.nixlore.dev>
In-Reply-To: <339062@nixpkgs.nixlore.dev>
References: <339062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339062/commits/0a5e4d16668017bb4a36781f04df2c6173251238
X-GitHub-Login: icewind1991
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

chromedriver is the only thing stopping this from building on aarch64 linux and isn't required to run the test
---
 pkgs/by-name/si/single-file-cli/package.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/si/single-file-cli/package.nix b/pkgs/by-name/si/single-file-cli/package.nix
index 13da0e896d15..d6aa4d28a7d8 100644
--- a/pkgs/by-name/si/single-file-cli/package.nix
+++ b/pkgs/by-name/si/single-file-cli/package.nix
@@ -4,7 +4,6 @@
   buildNpmPackage,
   fetchFromGitHub,
   chromium,
-  chromedriver,
   python3,
 }:
 buildNpmPackage {
@@ -19,7 +18,7 @@ buildNpmPackage {
   };
   npmDepsHash = "sha256-wiBpWw9nb/pWVGIc4Vl/IxxR5ic0LzLMMr3WxRNvYdM=";
 
-  nativeCheckInputs = [chromium chromedriver];
+  nativeCheckInputs = [chromium];
   doCheck = stdenv.isLinux;
 
   postBuild = ''
@@ -34,8 +33,7 @@ buildNpmPackage {
 
     ./single-file \
       --browser-headless \
-      --web-driver-executable-path=chromedriver \
-      --back-end=webdriver-chromium \
+      --browser-executable-path chromium-browser\
       http://127.0.0.1:8000
 
     grep -F 'Page saved with SingleFile' 'Directory listing for'*.html
