From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] maliit-keyboard: 2.3.1 -> 2.3.1-unstable-2024-09-04
Date: Thu, 19 Jun 2025 20:32:49 +0000
Message-ID: <418258.patch.1f8aaa21d801@nixpkgs.nixlore.dev>
In-Reply-To: <418258@nixpkgs.nixlore.dev>
References: <418258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418258/commits/1f8aaa21d80125cc2eee097a470c938b3d87a801
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No release since 2022, contains miscellaneous fixes. Upstream dropped
Presage support, since it’s been unmaintained since 2018 and is
apparently net‐negative for UX anyway. This trims 75 MiB from the
uncompressed Plasma installer closure.

Changelog: <https://github.com/maliit/keyboard/compare/refs/tags/2.3.1...cbb0bbfa67354df76c25dbc3b1ea99a376fd15bb>
---
 pkgs/applications/misc/maliit-keyboard/default.nix | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/misc/maliit-keyboard/default.nix b/pkgs/applications/misc/maliit-keyboard/default.nix
index d3522e47e16a..7a470d8281f2 100644
--- a/pkgs/applications/misc/maliit-keyboard/default.nix
+++ b/pkgs/applications/misc/maliit-keyboard/default.nix
@@ -8,7 +8,6 @@
   libchewing,
   libpinyin,
   maliit-framework,
-  presage,
   qtfeedback,
   qtmultimedia,
   qtquickcontrols2,
@@ -19,15 +18,15 @@
   wrapGAppsHook3,
 }:
 
-mkDerivation rec {
+mkDerivation {
   pname = "maliit-keyboard";
-  version = "2.3.1";
+  version = "2.3.1-unstable-2024-09-04";
 
   src = fetchFromGitHub {
     owner = "maliit";
     repo = "keyboard";
-    rev = version;
-    sha256 = "sha256-XH3sKQuNMLgJi2aV+bnU2cflwkFIw4RYVfxzQiejCT0=";
+    rev = "cbb0bbfa67354df76c25dbc3b1ea99a376fd15bb";
+    sha256 = "sha256-6ITlV/RJkPDrnsFyeWYWaRTYTaY6NAbHDqpUZGGKyi4=";
   };
 
   postPatch = ''
@@ -41,7 +40,6 @@ mkDerivation rec {
     libchewing
     libpinyin
     maliit-framework
-    presage
     qtfeedback
     qtmultimedia
     qtquickcontrols2
