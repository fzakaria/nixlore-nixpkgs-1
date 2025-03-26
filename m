From: "Tanya" <tanyaarora1866@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 097/100] duplicity: disable test_black due to Black version conflict
Date: Wed, 26 Mar 2025 21:10:23 +0000
Message-ID: <393510.patch.c8c06a2c149e@nixpkgs.nixlore.dev>
In-Reply-To: <393510@nixpkgs.nixlore.dev>
References: <393510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393510/commits/c8c06a2c149ee9b0baf232f4a73542609d04f65c
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f2bb565322a98276440d43e10193f1f86290aff2)
---
 pkgs/by-name/du/duplicity/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/du/duplicity/package.nix b/pkgs/by-name/du/duplicity/package.nix
index 23940a0d7462..393770c28c98 100644
--- a/pkgs/by-name/du/duplicity/package.nix
+++ b/pkgs/by-name/du/duplicity/package.nix
@@ -56,6 +56,7 @@ let
       # ************* Module duplicity.backends.swiftbackend
       # duplicity/backends/swiftbackend.py:176: [E0401(import-error), SwiftBackend._put] Unable to import 'swiftclient.service'
       "test_pylint"
+      "test_black"
     ];
 
     nativeBuildInputs = [
@@ -65,7 +66,6 @@ let
       wrapGAppsNoGuiHook
       python3.pkgs.setuptools-scm
       python3.pkgs.pycodestyle
-      python3.pkgs.black
       python3.pkgs.pylint
     ];
 
