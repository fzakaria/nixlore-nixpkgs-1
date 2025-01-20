From: "arthsmn" <arthsmn@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kryptor: 4.1.0 -> 4.1.1
Date: Mon, 20 Jan 2025 19:49:53 +0000
Message-ID: <375371.patch.f8ad478e1265@nixpkgs.nixlore.dev>
In-Reply-To: <375371@nixpkgs.nixlore.dev>
References: <375371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375371/commits/f8ad478e12652aa5e561cf90adb415ecf3237c06
X-GitHub-Login: arthsmn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kr/kryptor/deps.json   | 16 ++++++++--------
 pkgs/by-name/kr/kryptor/package.nix |  8 +++-----
 2 files changed, 11 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/kr/kryptor/deps.json b/pkgs/by-name/kr/kryptor/deps.json
index 9ef3c11de485..ea17d5e91950 100644
--- a/pkgs/by-name/kr/kryptor/deps.json
+++ b/pkgs/by-name/kr/kryptor/deps.json
@@ -1,23 +1,23 @@
 [
   {
     "pname": "Geralt",
-    "version": "2.1.0",
-    "hash": "sha256-BCXJKa9200GFqlm0GFAyAxGRzlorFxHct83VXyZZlvQ="
+    "version": "3.3.0",
+    "hash": "sha256-vTGhyPsE5xxfM4nbADq54wM9FpEXLJgxuT5a2WvY79g="
   },
   {
     "pname": "libsodium",
-    "version": "1.0.18.4",
-    "hash": "sha256-mdV0etNrKc5rjsIxhCkj7qafT+yv6PTuYCheveVjPwI="
+    "version": "1.0.20.1",
+    "hash": "sha256-wd/z31FRbcaVGrogSNVjefEYWjNxTGzQd04DOlY1PFE="
   },
   {
     "pname": "McMaster.Extensions.CommandLineUtils",
-    "version": "4.0.2",
-    "hash": "sha256-e+UEOOxYPOEcX6QXTU8F+G5093qPSrfOqsYCLDcwSvQ="
+    "version": "4.1.1",
+    "hash": "sha256-K10ukfRqcRIKJT7PFxc7NFpKWRT+FIDg8IJAR8HA5Eo="
   },
   {
     "pname": "Monocypher",
-    "version": "0.3.0",
-    "hash": "sha256-InbhO6d2wZ96Zl69b+KIUVM6XRU1X1op6e15afx6hps="
+    "version": "0.4.1",
+    "hash": "sha256-mfLdmQkgsmpCdQuxbdU0IE900FfPrWTdi1iN/ZBL0ow="
   },
   {
     "pname": "System.ComponentModel.Annotations",
diff --git a/pkgs/by-name/kr/kryptor/package.nix b/pkgs/by-name/kr/kryptor/package.nix
index fd67efee2d0d..bcfeffc3a0d8 100644
--- a/pkgs/by-name/kr/kryptor/package.nix
+++ b/pkgs/by-name/kr/kryptor/package.nix
@@ -8,23 +8,21 @@
 
 buildDotnetModule rec {
   pname = "kryptor";
-  version = "4.1.0";
+  version = "4.1.1";
 
   src = fetchFromGitHub {
     owner = "samuel-lucas6";
     repo = "Kryptor";
     tag = "v${version}";
-    hash = "sha256-BxUmDzmfvRelQDHb5uLcQ2YPL7ClxZNFGm/gQoDK8t8=";
+    hash = "sha256-+pG3u4U3IZ6jw2p2f1jptX7C/qt0mPIcMG82XYtPzbs=";
   };
 
   dotnet-sdk = dotnetCorePackages.sdk_8_0;
-  projectFile = "src/Kryptor.sln";
+  projectFile = "src/Kryptor/Kryptor.csproj";
   nugetDeps = ./deps.json;
 
   executables = [ "kryptor" ];
 
-  dotnetFlags = [ "-p:TargetFramework=net8.0" ];
-
   doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
 
