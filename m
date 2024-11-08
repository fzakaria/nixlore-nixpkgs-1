From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] mutagen: format with nixfmt
Date: Fri, 08 Nov 2024 21:19:13 +0000
Message-ID: <354597.patch.812656ba39d6@nixpkgs.nixlore.dev>
In-Reply-To: <354597@nixpkgs.nixlore.dev>
References: <354597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354597/commits/812656ba39d616904bd27c4138f44f4a56ec1db9
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/mutagen/default.nix | 55 ++++++++++++++++++-----------
 1 file changed, 35 insertions(+), 20 deletions(-)

diff --git a/pkgs/tools/misc/mutagen/default.nix b/pkgs/tools/misc/mutagen/default.nix
index f5f0f82c6817..7a207effd8c9 100644
--- a/pkgs/tools/misc/mutagen/default.nix
+++ b/pkgs/tools/misc/mutagen/default.nix
@@ -1,4 +1,11 @@
-{ lib, stdenv, buildGoModule, fetchFromGitHub, fetchzip, installShellFiles }:
+{
+  lib,
+  stdenv,
+  buildGoModule,
+  fetchFromGitHub,
+  fetchzip,
+  installShellFiles,
+}:
 
 buildGoModule rec {
   pname = "mutagen";
@@ -28,25 +35,33 @@ buildGoModule rec {
 
   doCheck = false;
 
-  subPackages = [ "cmd/mutagen" "cmd/mutagen-agent" ];
-
-  tags = [ "mutagencli" "mutagenagent" ];
-
-  postInstall = ''
-    install -d $out/libexec
-    ln -s ${agents}/mutagen-agents.tar.gz $out/libexec/
-  '' + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
-    $out/bin/mutagen generate \
-      --bash-completion-script mutagen.bash \
-      --fish-completion-script mutagen.fish \
-      --zsh-completion-script mutagen.zsh
-
-    installShellCompletion \
-      --cmd mutagen \
-      --bash mutagen.bash \
-      --fish mutagen.fish \
-      --zsh mutagen.zsh
-  '';
+  subPackages = [
+    "cmd/mutagen"
+    "cmd/mutagen-agent"
+  ];
+
+  tags = [
+    "mutagencli"
+    "mutagenagent"
+  ];
+
+  postInstall =
+    ''
+      install -d $out/libexec
+      ln -s ${agents}/mutagen-agents.tar.gz $out/libexec/
+    ''
+    + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+      $out/bin/mutagen generate \
+        --bash-completion-script mutagen.bash \
+        --fish-completion-script mutagen.fish \
+        --zsh-completion-script mutagen.zsh
+
+      installShellCompletion \
+        --cmd mutagen \
+        --bash mutagen.bash \
+        --fish mutagen.fish \
+        --zsh mutagen.zsh
+    '';
 
   meta = with lib; {
     description = "Make remote development work with your local tools";
