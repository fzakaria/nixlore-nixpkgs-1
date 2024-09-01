From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] geocode-glib.tests.installed-tests: Fix
Date: Sun, 01 Sep 2024 20:56:35 +0000
Message-ID: <338891.patch.da19f27bd463@nixpkgs.nixlore.dev>
In-Reply-To: <338891@nixpkgs.nixlore.dev>
References: <338891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338891/commits/da19f27bd463b3e76a40f18a2076927a90840589
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Were added in https://www.github.com/GNOME/geocode-glib/commit/c670fb9afe886f26448a8a4654a3b52a90386c1f

https://hydra.nixos.org/build/270814594/log
---
 nixos/tests/installed-tests/geocode-glib.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/nixos/tests/installed-tests/geocode-glib.nix b/nixos/tests/installed-tests/geocode-glib.nix
index fcb38c96ab0f..76a32ee2849a 100644
--- a/nixos/tests/installed-tests/geocode-glib.nix
+++ b/nixos/tests/installed-tests/geocode-glib.nix
@@ -4,8 +4,10 @@ makeInstalledTest {
   testConfig = {
     i18n.supportedLocales = [
       "en_US.UTF-8/UTF-8"
-      # The tests require this locale available.
+      # The tests require these locales.
       "en_GB.UTF-8/UTF-8"
+      "cs_CZ.UTF-8/UTF-8"
+      "sv_SE.UTF-8/UTF-8"
     ];
   };
 
