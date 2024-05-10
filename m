From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] flutter: enable riscv64-linux
Date: Fri, 10 May 2024 16:19:45 +0000
Message-ID: <310630.patch.ff56f79e561d@nixpkgs.nixlore.dev>
In-Reply-To: <310630@nixpkgs.nixlore.dev>
References: <310630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310630/commits/ff56f79e561dbfeb89c04183a17851cc6d005bd6
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/flutter/artifacts/fetch-artifacts.nix           | 1 +
 pkgs/development/compilers/flutter/default.nix                | 4 ++++
 pkgs/development/compilers/flutter/flutter.nix                | 2 +-
 pkgs/development/compilers/flutter/versions/3_19/data.json    | 1 +
 4 files changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/flutter/artifacts/fetch-artifacts.nix b/pkgs/development/compilers/flutter/artifacts/fetch-artifacts.nix
index 0e1ce6e678cb..1e152355d688 100644
--- a/pkgs/development/compilers/flutter/artifacts/fetch-artifacts.nix
+++ b/pkgs/development/compilers/flutter/artifacts/fetch-artifacts.nix
@@ -48,6 +48,7 @@ runCommand "flutter-artifacts-${flutterPlatform}-${systemPlatform}"
   NIX_FLUTTER_OPERATING_SYSTEM = {
     "x86_64-linux" = "linux";
     "aarch64-linux" = "linux";
+    "riscv64-linux" = "linux";
     "x86_64-darwin" = "macos";
     "aarch64-darwin" = "macos";
   }.${systemPlatform};
diff --git a/pkgs/development/compilers/flutter/default.nix b/pkgs/development/compilers/flutter/default.nix
index 6d2d90466033..e8eb88aacba2 100644
--- a/pkgs/development/compilers/flutter/default.nix
+++ b/pkgs/development/compilers/flutter/default.nix
@@ -30,6 +30,10 @@ let
               url = "https://storage.googleapis.com/dart-archive/channels/stable/release/${dartVersion}/sdk/dartsdk-linux-arm64-release.zip";
               sha256 = dartHash.aarch64-linux;
             };
+            "${dartVersion}-riscv64-linux" = fetchzip {
+              url = "https://storage.googleapis.com/dart-archive/channels/stable/release/${dartVersion}/sdk/dartsdk-linux-riscv64-release.zip";
+              sha256 = dartHash.riscv64-linux;
+            };
             "${dartVersion}-x86_64-darwin" = fetchzip {
               url = "https://storage.googleapis.com/dart-archive/channels/stable/release/${dartVersion}/sdk/dartsdk-macos-x64-release.zip";
               sha256 = dartHash.x86_64-darwin;
diff --git a/pkgs/development/compilers/flutter/flutter.nix b/pkgs/development/compilers/flutter/flutter.nix
index aa73a62fab14..1c54d9c0475a 100644
--- a/pkgs/development/compilers/flutter/flutter.nix
+++ b/pkgs/development/compilers/flutter/flutter.nix
@@ -140,7 +140,7 @@ let
         '';
         homepage = "https://flutter.dev";
         license = licenses.bsd3;
-        platforms = [ "x86_64-linux" "aarch64-linux" "x86_64-darwin" "aarch64-darwin" ];
+        platforms = [ "x86_64-linux" "aarch64-linux" "riscv64-linux" "x86_64-darwin" "aarch64-darwin" ];
         maintainers = teams.flutter.members ++ (with maintainers; [
           babariviere ericdallo
         ]);
diff --git a/pkgs/development/compilers/flutter/versions/3_19/data.json b/pkgs/development/compilers/flutter/versions/3_19/data.json
index 9eeddd3361dd..9d2fd17f51be 100644
--- a/pkgs/development/compilers/flutter/versions/3_19/data.json
+++ b/pkgs/development/compilers/flutter/versions/3_19/data.json
@@ -5,6 +5,7 @@
   "dartHash": {
     "x86_64-linux": "sha256-eO8qcSQNWGEz/5oVaJ5tjRMnGy2aq3PbcF15z/Pi3xQ=",
     "aarch64-linux": "sha256-K/sxpQAVd5Z75KPCb3XbIZ8dhuS/zTIDgO/YZoIKQjU=",
+    "riscv64-linux": "sha256-B6oYUTlMemA143C/N8f17uTtA62U7o5TxOOy+/KdjqM=",
     "x86_64-darwin": "sha256-Zh+nXms2NIOuS3Cc25kQT2ZKUXW3NbDZB6CugI4GJnM=",
     "aarch64-darwin": "sha256-5mSNavcc3l8Cv3WkJFTjtpbR/x6MRZ1i9iwyv7V1BYQ="
   },
