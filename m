From: "Phani Rithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] pfetch: add version check
Date: Mon, 23 Dec 2024 07:26:21 +0000
Message-ID: <367570.patch.5aab9a0db467@nixpkgs.nixlore.dev>
In-Reply-To: <367570@nixpkgs.nixlore.dev>
References: <367570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367570/commits/5aab9a0db467db80934555f7872971ada8010a28
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Gaétan Lepage <33058747+GaetanLepage@users.noreply.github.com>
---
 pkgs/by-name/pf/pfetch/package.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/by-name/pf/pfetch/package.nix b/pkgs/by-name/pf/pfetch/package.nix
index a545a2f426bd..a78dcd9d4edd 100644
--- a/pkgs/by-name/pf/pfetch/package.nix
+++ b/pkgs/by-name/pf/pfetch/package.nix
@@ -2,6 +2,8 @@
   lib,
   stdenvNoCC,
   fetchFromGitHub,
+  gitUpdater,
+  versionCheckHook,
 }:
 
 stdenvNoCC.mkDerivation rec {
@@ -21,6 +23,16 @@ stdenvNoCC.mkDerivation rec {
     install -Dm755 -t $out/bin pfetch
   '';
 
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  versionCheckProgramArg = [ "--version" ];
+  doInstallCheck = true;
+
+  passthru = {
+    updateScript = gitUpdater { };
+  };
+
   meta = {
     description = "Pretty system information tool written in POSIX sh";
     homepage = "https://github.com/Un1q32/pfetch";
