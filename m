From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] mbrola-voices: init at 0-unstable-2020-03-30
Date: Sat, 06 Jul 2024 21:45:30 +0000
Message-ID: <325124.patch.8af3b1475bcd@nixpkgs.nixlore.dev>
In-Reply-To: <325124@nixpkgs.nixlore.dev>
References: <325124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325124/commits/8af3b1475bcda1d5a833ba18cc4021449cb27e68
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Extracted from mbrola.
---
 pkgs/applications/audio/mbrola/default.nix | 18 ++------------
 pkgs/by-name/mb/mbrola-voices/package.nix  | 28 ++++++++++++++++++++++
 2 files changed, 30 insertions(+), 16 deletions(-)
 create mode 100644 pkgs/by-name/mb/mbrola-voices/package.nix

diff --git a/pkgs/applications/audio/mbrola/default.nix b/pkgs/applications/audio/mbrola/default.nix
index 6cc20269dcf3..18f1bb336993 100644
--- a/pkgs/applications/audio/mbrola/default.nix
+++ b/pkgs/applications/audio/mbrola/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, lib, fetchFromGitHub, runCommandLocal }:
+{ stdenv, lib, fetchFromGitHub, runCommandLocal, mbrola-voices }:
 
 let
   pname = "mbrola";
@@ -12,20 +12,6 @@ let
     homepage = "https://github.com/numediart/MBROLA";
   };
 
-  # Very big (0.65 G) so kept as a fixed-output derivation to limit "duplicates".
-  voices = fetchFromGitHub {
-    owner = "numediart";
-    repo = "MBROLA-voices";
-    rev = "fe05a0ccef6a941207fd6aaad0b31294a1f93a51";  # using latest commit
-    sha256 = "1w0y2xjp9rndwdjagp2wxh656mdm3d6w9cs411g27rjyfy1205a0";
-
-    name = "${pname}-voices-${version}";
-    meta = meta // {
-      description = "Speech synthesizer based on the concatenation of diphones (voice files)";
-      homepage = "https://github.com/numediart/MBROLA-voices";
-    };
-  };
-
   bin = stdenv.mkDerivation {
     pname = "${pname}-bin";
     inherit version;
@@ -60,7 +46,7 @@ in
     }
     ''
       mkdir -p "$out/share/mbrola"
-      ln -s '${voices}/data' "$out/share/mbrola/voices"
+      ln -s '${mbrola-voices}/share' "$out/share"
       ln -s '${bin}/bin' "$out/"
     ''
 
diff --git a/pkgs/by-name/mb/mbrola-voices/package.nix b/pkgs/by-name/mb/mbrola-voices/package.nix
new file mode 100644
index 000000000000..bcc643401477
--- /dev/null
+++ b/pkgs/by-name/mb/mbrola-voices/package.nix
@@ -0,0 +1,28 @@
+{ lib, fetchFromGitHub }:
+
+# Very big (0.65 G) so kept as a fixed-output derivation to limit "duplicates".
+fetchFromGitHub {
+  pname = "mbrola-voices";
+  version = "0-unstable-2020-03-30";
+
+  owner = "numediart";
+  repo = "MBROLA-voices";
+  rev = "fe05a0ccef6a941207fd6aaad0b31294a1f93a51";
+  hash = "sha256-vtPHGC/CoyZeWkKcCydY3GDaccOx3jDGposJodhiL3Y=";
+
+  postFetch = ''
+    mkdir -p "$out/share/"{mbrola,doc/mbrola-voices}
+    mv "$out/data" "$out/share/mbrola/voices"
+    mv "$out/"{LICENSE.md,README.md} "$out/share/doc/mbrola-voices"
+  '';
+
+  meta = with lib; {
+    description = "Data files of mbrola speech synthesizer voices";
+    homepage = "https://github.com/numediart/MBROLA-voices";
+    # Choosing to interpret https://github.com/numediart/MBROLA-voices/blob/fe05a0ccef6a941207fd6aaad0b31294a1f93a51/LICENSE.md liberally:
+    # “When no charge is made, this database may be copied and distributed freely, provided that this notice is copied and distributed with it.”
+    license = licenses.agpl3Plus;
+    maintainers = with maintainers; [ davidak ];
+    platforms = platforms.all;
+  };
+}
