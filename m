From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] aporetic-bin: init at 1.1.0
Date: Fri, 11 Apr 2025 04:56:42 +0000
Message-ID: <397867.patch.b3b3e3785637@nixpkgs.nixlore.dev>
In-Reply-To: <397867@nixpkgs.nixlore.dev>
References: <397867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397867/commits/b3b3e378563705c6988ab5848638f753f07189ae
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/aporetic-bin/package.nix | 39 ++++++++++++++++++++++++
 pkgs/by-name/ap/aporetic/package.nix     |  2 +-
 2 files changed, 40 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/ap/aporetic-bin/package.nix

diff --git a/pkgs/by-name/ap/aporetic-bin/package.nix b/pkgs/by-name/ap/aporetic-bin/package.nix
new file mode 100644
index 000000000000..fe9d0b1753d2
--- /dev/null
+++ b/pkgs/by-name/ap/aporetic-bin/package.nix
@@ -0,0 +1,39 @@
+{
+  stdenvNoCC,
+  lib,
+  fetchFromGitHub,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "aporetic-bin";
+  version = "1.1.0";
+
+  src = fetchFromGitHub {
+    owner = "protesilaos";
+    repo = "aporetic";
+    tag = finalAttrs.version;
+    hash = "sha256-5lPViAo9SztOdds6HEmKJpT17tgcxmU/voXDffxTMDI=";
+  };
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/share/fonts/truetype
+    cp -r $src/{aporetic-sans-mono,aporetic-sans,aporetic-serif-mono,aporetic-serif} $out/share/fonts/truetype
+
+    runHook postInstall
+  '';
+
+  meta = {
+    homepage = "https://github.com/protesilaos/aporetic";
+    description = ''
+      Custom build of Iosevka with different style and metrics than the default. This is the successor to my "Iosevka Comfy" fonts.
+    '';
+    license = lib.licenses.ofl;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [
+      DamienCassou
+      drupol
+    ];
+  };
+})
diff --git a/pkgs/by-name/ap/aporetic/package.nix b/pkgs/by-name/ap/aporetic/package.nix
index 54b2f4f50673..e16b39318fd3 100644
--- a/pkgs/by-name/ap/aporetic/package.nix
+++ b/pkgs/by-name/ap/aporetic/package.nix
@@ -57,7 +57,7 @@ symlinkJoin {
   meta = {
     inherit (src.meta) homepage;
     description = ''
-      Custom build of Iosevka with different style and metrics than the default. This is the successor to my "Iosevka Comfy" fonts.
+      Custom build of Iosevka with different style and metrics than the default, successor to my "Iosevka Comfy" fonts
     '';
     license = lib.licenses.ofl;
     platforms = iosevka.meta.platforms;
