From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] uiua{,-unstable}: refactor
Date: Sun, 05 Jan 2025 02:18:53 +0000
Message-ID: <371040.patch.0d95bdb72cae@nixpkgs.nixlore.dev>
In-Reply-To: <371040@nixpkgs.nixlore.dev>
References: <371040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371040/commits/0d95bdb72cae59d8e77bbf83f5118913ce1e3b0f
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- use `tag` instead of `rev` in `fetchFromGitHub`
- add `versionCheckHook`
---
 pkgs/by-name/ui/uiua/package.nix  | 7 ++++++-
 pkgs/by-name/ui/uiua/stable.nix   | 2 +-
 pkgs/by-name/ui/uiua/unstable.nix | 2 +-
 3 files changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ui/uiua/package.nix b/pkgs/by-name/ui/uiua/package.nix
index b0a59ab2cab7..267b6dd35c68 100644
--- a/pkgs/by-name/ui/uiua/package.nix
+++ b/pkgs/by-name/ui/uiua/package.nix
@@ -6,6 +6,7 @@
   rustPlatform,
   fetchFromGitHub,
   pkg-config,
+  versionCheckHook,
 
   libffi,
   audioSupport ? true,
@@ -34,7 +35,7 @@ lib.fix (
     src = fetchFromGitHub {
       owner = "uiua-lang";
       repo = "uiua";
-      inherit (versionInfo) rev hash;
+      inherit (versionInfo) tag hash;
     };
 
     nativeBuildInputs =
@@ -50,6 +51,10 @@ lib.fix (
       ++ lib.optional audioSupport "audio"
       ++ lib.optional webcamSupport "webcam";
 
+    nativeInstallCheckInputs = [ versionCheckHook ];
+    versionCheckProgramArg = "--version";
+    doInstallCheck = true;
+
     passthru.updateScript = versionInfo.updateScript;
     passthru.tests.run = runCommand "uiua-test-run" { nativeBuildInputs = [ uiua ]; } ''
       uiua init
diff --git a/pkgs/by-name/ui/uiua/stable.nix b/pkgs/by-name/ui/uiua/stable.nix
index 8c777a7cac6c..54fa065f5a1e 100644
--- a/pkgs/by-name/ui/uiua/stable.nix
+++ b/pkgs/by-name/ui/uiua/stable.nix
@@ -1,6 +1,6 @@
 rec {
   version = "0.14.1";
-  rev = version;
+  tag = version;
   hash = "sha256-+FiJYxB2Lb1B7l9QEuB/XzdEYgJZmYAQpKimRIhWwhc=";
   cargoHash = "sha256-0ZK87aX3akEPEXIsFrbOvTfhW24TZCuCcSVp+j8ylyg=";
   updateScript = ./update-stable.sh;
diff --git a/pkgs/by-name/ui/uiua/unstable.nix b/pkgs/by-name/ui/uiua/unstable.nix
index 847c99ef207e..0f9b6f39cbc1 100644
--- a/pkgs/by-name/ui/uiua/unstable.nix
+++ b/pkgs/by-name/ui/uiua/unstable.nix
@@ -1,6 +1,6 @@
 rec {
   version = "0.14.1";
-  rev = version;
+  tag = version;
   hash = "sha256-+FiJYxB2Lb1B7l9QEuB/XzdEYgJZmYAQpKimRIhWwhc=";
   cargoHash = "sha256-0ZK87aX3akEPEXIsFrbOvTfhW24TZCuCcSVp+j8ylyg=";
   updateScript = ./update-unstable.sh;
