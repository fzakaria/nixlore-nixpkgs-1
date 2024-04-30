From: "Hannes" <33062605+HannesGitH@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] use @FlafyDev 's android composition
Date: Tue, 30 Apr 2024 12:45:52 +0000
Message-ID: <307983.patch.7738e19bfc92@nixpkgs.nixlore.dev>
In-Reply-To: <307983@nixpkgs.nixlore.dev>
References: <307983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307983/commits/7738e19bfc92d67fd34650a4f853313575f73f6b
X-GitHub-Login: HannesGitH
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/flutter/default.nix | 18 +++++++++++++++++-
 1 file changed, 17 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/flutter/default.nix b/pkgs/build-support/flutter/default.nix
index c74599804c33..d7b5aa33dd74 100644
--- a/pkgs/build-support/flutter/default.nix
+++ b/pkgs/build-support/flutter/default.nix
@@ -157,7 +157,23 @@ let
     in universal // {
 
       nativeBuildInputs = (universal.nativeBuildInputs or [ ]) ++ [
-        args.androidSdk or androidenv.androidPkgs_9_0.androidsdk
+        (args.androidSdk or (let buildToolsVersionForAapt2 = "34.0.0"; in androidenv.composeAndroidPackages {
+          buildToolsVersions = [buildToolsVersionForAapt2 "30.0.3"];
+          platformVersions = ["34" "33" "31" "30"];
+          abiVersions = ["armeabi-v7a" "arm64-v8a" "x86" "x86_64"];
+          toolsVersion = "26.1.1";
+          platformToolsVersion = "33.0.3";
+          extraLicenses = [
+            "android-googletv-license"
+            "android-sdk-arm-dbt-license"
+            "android-sdk-license"
+            "android-sdk-preview-license"
+            "google-gdk-license"
+            "intel-android-extra-license"
+            "intel-android-sysimage-license"
+            "mips-android-sysimage-license"
+          ];
+        }).androidsdk)
         jdk17
         # pkgs-stable.androidenv.emulateApp #TODO: output avd running the apk into $out/bin/${pname} to make nix run .#android available or something
       ];
