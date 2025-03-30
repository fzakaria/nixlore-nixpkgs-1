From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/i18n.inputMethod: fix strictDeps build
Date: Sun, 30 Mar 2025 13:39:53 +0000
Message-ID: <394617.patch.2c4af78b3167@nixpkgs.nixlore.dev>
In-Reply-To: <394617@nixpkgs.nixlore.dev>
References: <394617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394617/commits/2c4af78b316770b208fb8595bf9e24c0f1282113
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/i18n/input-method/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/i18n/input-method/default.nix b/nixos/modules/i18n/input-method/default.nix
index d84be512b39f..9402343123fd 100644
--- a/nixos/modules/i18n/input-method/default.nix
+++ b/nixos/modules/i18n/input-method/default.nix
@@ -21,8 +21,10 @@ let
       {
         preferLocalBuild = true;
         allowSubstitutes = false;
-        buildInputs = [
+        nativeBuildInputs = [
           pkgs.gtk2
+        ];
+        buildInputs = [
           cfg.package
         ];
       }
@@ -36,8 +38,10 @@ let
       {
         preferLocalBuild = true;
         allowSubstitutes = false;
-        buildInputs = [
+        nativeBuildInputs = [
           pkgs.gtk3
+        ];
+        buildInputs = [
           cfg.package
         ];
       }
