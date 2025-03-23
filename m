From: "Tanya" <tanyaarora1866@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] duplicity: disable test_black due to Black version conflict
Date: Sun, 23 Mar 2025 21:25:59 +0000
Message-ID: <392516.patch.f2bb565322a9@nixpkgs.nixlore.dev>
In-Reply-To: <392516@nixpkgs.nixlore.dev>
References: <392516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392516/commits/f2bb565322a98276440d43e10193f1f86290aff2
X-GitHub-Login: tanya1866
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/du/duplicity/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/du/duplicity/package.nix b/pkgs/by-name/du/duplicity/package.nix
index 2e15d2aaca06..682137beb903 100644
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
 
