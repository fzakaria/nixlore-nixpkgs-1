From: "Nicky Mouha" <nmouha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] yt-dlp: fix impersonation with curl-cffi
Date: Mon, 02 Jun 2025 21:58:35 +0000
Message-ID: <413385.patch.07a8ac3ec50a@nixpkgs.nixlore.dev>
In-Reply-To: <413385@nixpkgs.nixlore.dev>
References: <413385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413385/commits/07a8ac3ec50ac305aee8601fd624bcc20ad06979
X-GitHub-Login: nmouha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/yt/yt-dlp/package.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/yt/yt-dlp/package.nix b/pkgs/by-name/yt/yt-dlp/package.nix
index 1ced3d46f137..b61c67daa9bd 100644
--- a/pkgs/by-name/yt/yt-dlp/package.nix
+++ b/pkgs/by-name/yt/yt-dlp/package.nix
@@ -20,13 +20,13 @@ python3Packages.buildPythonApplication rec {
   # The websites yt-dlp deals with are a very moving target. That means that
   # downloads break constantly. Because of that, updates should always be backported
   # to the latest stable release.
-  version = "2025.6.30";
+  version = "2025.7.21";
   pyproject = true;
 
   src = fetchPypi {
     inherit version;
     pname = "yt_dlp";
-    hash = "sha256-bQroVcClW/zCjf+6gE7IUlublV00pBGRoVYaTOwD2L0=";
+    hash = "sha256-Rvu1Pqsa++GExFtMF+mm66YUvmgOTAneWLeCYp0Nf0M=";
   };
 
   build-system = with python3Packages; [
@@ -49,24 +49,24 @@ python3Packages.buildPythonApplication rec {
     curl-cffi = [
       (python3Packages.buildPythonPackage rec {
         pname = "curl-cffi";
-        version = "0.12.0b1";
+        version = "0.12.1b2";
         src =
           {
             x86_64-linux = fetchurl {
               url = "https://github.com/lexiforest/curl_cffi/releases/download/v${version}/curl_cffi-${version}-cp39-abi3-manylinux_2_17_x86_64.manylinux2014_x86_64.whl";
-              hash = "sha256-4lyjd35DYWKYoZBmJXINqSLbhbG2huusK2VEj4Sd7Ok=";
+              hash = "sha256-J4TZkJbluJ1fg4cXrMmBsjnEL8INoRof37txBgx0T4E=";
             };
             aarch64-linux = fetchurl {
               url = "https://github.com/lexiforest/curl_cffi/releases/download/v${version}/curl_cffi-${version}-cp39-abi3-manylinux_2_17_aarch64.manylinux2014_aarch64.whl";
-              hash = "sha256-FW1d8i3+o3SVtSSXkVnaUhyu0diupCws35VtrC7fVKE=";
+              hash = "sha256-bVaC49j0suhU8GcgR/UjPj17Grd33iz4yfz7ypbtums=";
             };
             x86_64-darwin = fetchurl {
               url = "https://github.com/lexiforest/curl_cffi/releases/download/v${version}/curl_cffi-${version}-cp39-abi3-macosx_10_9_x86_64.whl";
-              hash = "sha256-buBMS17U5Pvos0SIRfsBl9wMqEJK9AGW79iH7Y/u9GY=";
+              hash = "sha256-8dH0FsbheSfoHbGIeknmnxuWMKCjpUBXUPbfH9hwkSw=";
             };
             aarch64-darwin = fetchurl {
               url = "https://github.com/lexiforest/curl_cffi/releases/download/v${version}/curl_cffi-${version}-cp39-abi3-macosx_11_0_arm64.whl";
-              hash = "sha256-FLoTFXqa7WTf4s5r7SqVfjcfmZm87YHTFTZo1aIT+yU=";
+              hash = "sha256-0T7FwV2IGeWIyfDQmneSbhEwHf/p5BqFGW12ulmoWvE=";
             };
           }
           ."${stdenv.hostPlatform.system}"
