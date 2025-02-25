From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qmk-udev-rules: 0.23.3 -> 0.27.13
Date: Tue, 25 Feb 2025 13:11:26 +0000
Message-ID: <385013.patch.badb661b33b2@nixpkgs.nixlore.dev>
In-Reply-To: <385013@nixpkgs.nixlore.dev>
References: <385013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385013/commits/badb661b33b2162ee3ffacc163dcdac57f23431e
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qm/qmk-udev-rules/package.nix | 16 +++++++++-------
 1 file changed, 9 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/qm/qmk-udev-rules/package.nix b/pkgs/by-name/qm/qmk-udev-rules/package.nix
index 8775e8dd37ee..d2bf06d03c0f 100644
--- a/pkgs/by-name/qm/qmk-udev-rules/package.nix
+++ b/pkgs/by-name/qm/qmk-udev-rules/package.nix
@@ -9,28 +9,30 @@
 
 stdenv.mkDerivation rec {
   pname = "qmk-udev-rules";
-  version = "0.23.3";
+  version = "0.27.13";
 
   src = fetchFromGitHub {
     owner = "qmk";
     repo = "qmk_firmware";
-    rev = version;
-    hash = "sha256-dFc6S9x7sBYZAQn0coZJpmGz66Fx0l4rrexjyB4k0zA=";
+    tag = version;
+    hash = "sha256-Zs508OQ0RYCg0f9wqR+VXUmVvhP/jCA3piwRq2ZpR84=";
   };
 
   dontBuild = true;
 
   installPhase = ''
     runHook preInstall
+
     install -D util/udev/50-qmk.rules $out/lib/udev/rules.d/50-qmk.rules
+
     runHook postInstall
   '';
 
-  meta = with lib; {
+  meta = {
     homepage = "https://github.com/qmk/qmk_firmware";
     description = "Official QMK udev rules list";
-    platforms = platforms.linux;
-    license = licenses.gpl2Only;
-    maintainers = with maintainers; [ ekleog ];
+    platforms = lib.platforms.linux;
+    license = lib.licenses.gpl2Only;
+    maintainers = with lib.maintainers; [ ekleog ];
   };
 }
