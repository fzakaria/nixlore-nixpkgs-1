From: "zspher" <66728045+zspher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rofi-calc: use lib.getExe
Date: Thu, 03 Jul 2025 18:25:17 +0000
Message-ID: <422173.patch.248f798c46c7@nixpkgs.nixlore.dev>
In-Reply-To: <422173@nixpkgs.nixlore.dev>
References: <422173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422173/commits/248f798c46c786085cf89159f2ae094d897e6aec
X-GitHub-Login: zspher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ro/rofi-calc/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ro/rofi-calc/package.nix b/pkgs/by-name/ro/rofi-calc/package.nix
index f53013e5a1c1..2c9efc44f650 100644
--- a/pkgs/by-name/ro/rofi-calc/package.nix
+++ b/pkgs/by-name/ro/rofi-calc/package.nix
@@ -44,7 +44,7 @@ stdenv.mkDerivation rec {
   postPatch = ''
     substituteInPlace src/calc.c --replace-fail \
       "qalc_binary = \"qalc\"" \
-      "qalc_binary = \"${libqalculate}/bin/qalc\""
+      "qalc_binary = \"${lib.getExe libqalculate}\""
 
     substituteInPlace src/meson.build --replace-fail \
       "rofi.get_variable('pluginsdir')" \
