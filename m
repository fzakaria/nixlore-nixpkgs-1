From: "Theodore Ni" <3806110+tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode: fix darwin build
Date: Thu, 10 Oct 2024 12:46:09 +0000
Message-ID: <347728.patch.9f688ac24ba5@nixpkgs.nixlore.dev>
In-Reply-To: <347728@nixpkgs.nixlore.dev>
References: <347728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347728/commits/9f688ac24ba5a2308950aa7b64e84cc6ace3bcf3
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that the ripgrep path has changed in 1.94.0.
---
 pkgs/applications/editors/vscode/generic.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vscode/generic.nix b/pkgs/applications/editors/vscode/generic.nix
index 5ed75a0ce32e..3a993c93b1db 100644
--- a/pkgs/applications/editors/vscode/generic.nix
+++ b/pkgs/applications/editors/vscode/generic.nix
@@ -233,8 +233,11 @@ in
   '' + (
     let
       vscodeRipgrep =
-        if stdenv.isDarwin then
-          "Contents/Resources/app/node_modules.asar.unpacked/@vscode/ripgrep/bin/rg"
+        if stdenv.hostPlatform.isDarwin then
+          if lib.versionAtLeast version "1.94.0" then
+            "Contents/Resources/app/node_modules/@vscode/ripgrep/bin/rg"
+          else
+            "Contents/Resources/app/node_modules.asar.unpacked/@vscode/ripgrep/bin/rg"
         else
           "resources/app/node_modules/@vscode/ripgrep/bin/rg";
     in
