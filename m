From: "isabel" <isabel@isabelroses.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] mangal: fix build
Date: Thu, 18 Jul 2024 23:10:14 +0000
Message-ID: <328284.patch.498701505d7a@nixpkgs.nixlore.dev>
In-Reply-To: <328284@nixpkgs.nixlore.dev>
References: <328284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328284/commits/498701505d7ac872c4e56cb4857d0a0860565a2c
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .git-blame-ignore-revs             | 3 +++
 pkgs/by-name/ma/mangal/package.nix | 2 +-
 2 files changed, 4 insertions(+), 1 deletion(-)

diff --git a/.git-blame-ignore-revs b/.git-blame-ignore-revs
index 012889bb2e82..0c5869db6b61 100644
--- a/.git-blame-ignore-revs
+++ b/.git-blame-ignore-revs
@@ -141,3 +141,6 @@ acd0e3898feb321cb9a71a0fd376f1157d0f4553
 
 # poptracker: format with nixfmt-rfc-style (#326697)
 ff5c8f6cc3d1f2e017e86d50965c14b71f00567b
+
+# mangal: format with nixfmt-rfc-style #328284
+3bb5e993cac3a6e1c3056d2bc9bf43eb2c7a5951
diff --git a/pkgs/by-name/ma/mangal/package.nix b/pkgs/by-name/ma/mangal/package.nix
index 65e26ee20556..c1d7c1540508 100644
--- a/pkgs/by-name/ma/mangal/package.nix
+++ b/pkgs/by-name/ma/mangal/package.nix
@@ -28,7 +28,7 @@ buildGoModule rec {
 
   postInstall = lib.optionalString (stdenv.hostPlatform == stdenv.buildPlatform) ''
     # Mangal creates a config file in the folder ~/.config/mangal and fails if not possible
-    export MANGAL_CONFIG_PATH=`mktemp -d`
+    export HOME=$(mktemp -d)
     installShellCompletion --cmd mangal \
       --bash <($out/bin/mangal completion bash) \
       --zsh <($out/bin/mangal completion zsh) \
