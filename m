From: "leiserfg" <leiserfg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] kitty: refactor skip another test in darwin
Date: Sun, 30 Mar 2025 17:11:43 +0000
Message-ID: <394677.patch.8a4b8a7e3dfa@nixpkgs.nixlore.dev>
In-Reply-To: <394677@nixpkgs.nixlore.dev>
References: <394677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394677/commits/8a4b8a7e3dfa8a886fb84da48ed7ab8da85ebdd9
X-GitHub-Login: leiserfg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ki/kitty/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ki/kitty/package.nix b/pkgs/by-name/ki/kitty/package.nix
index ca2fb1cf4abf..e650ee77190f 100644
--- a/pkgs/by-name/ki/kitty/package.nix
+++ b/pkgs/by-name/ki/kitty/package.nix
@@ -241,6 +241,9 @@ buildPythonApplication rec {
     substituteInPlace kitty_tests/shell_integration.py \
       --replace test_fish_integration no_test_fish_integration
 
+    substituteInPlace kitty_tests/fonts.py \
+      --replace test_fallback_font_not_last_resort no_test_fallback_font_not_last_resort
+
     # theme collection test starts an http server
     rm tools/themes/collection_test.go
     # passwd_test tries to exec /usr/bin/dscl
