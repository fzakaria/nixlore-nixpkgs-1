From: "eymeric" <eymericdechelette@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kde-geometry-change: init at 1.5
Date: Sun, 12 Jan 2025 11:35:58 +0000
Message-ID: <373151.patch.a34c17f367e8@nixpkgs.nixlore.dev>
In-Reply-To: <373151@nixpkgs.nixlore.dev>
References: <373151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373151/commits/a34c17f367e8593204674f6f68986f1e2c29b6f6
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/default.nix                          |  1 +
 .../kde-geometry-change/default.nix           | 39 +++++++++++++++++++
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/kde/third-party/kde-geometry-change/default.nix

diff --git a/pkgs/kde/default.nix b/pkgs/kde/default.nix
index 217405da9e33..35ac0c8967f8 100644
--- a/pkgs/kde/default.nix
+++ b/pkgs/kde/default.nix
@@ -91,6 +91,7 @@ let
         applet-window-buttons6 = self.callPackage ./third-party/applet-window-buttons6 { };
         dynamic-workspaces = self.callPackage ./third-party/dynamic-workspaces { };
         karousel = self.callPackage ./third-party/karousel { };
+        kde-geometry-change = self.callPackage ./third-party/kde-geometry-change { };
         koi = self.callPackage ./third-party/koi { };
         krohnkite = self.callPackage ./third-party/krohnkite { };
         kzones = self.callPackage ./third-party/kzones { };
diff --git a/pkgs/kde/third-party/kde-geometry-change/default.nix b/pkgs/kde/third-party/kde-geometry-change/default.nix
new file mode 100644
index 000000000000..af7d971a5c1b
--- /dev/null
+++ b/pkgs/kde/third-party/kde-geometry-change/default.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  kpackage,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "kde-geometry-change";
+  version = "1.5";
+
+  src = fetchFromGitHub {
+    owner = "peterfajdiga";
+    repo = "kwin4_effect_geometry_change";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-p4FpqagR8Dxi+r9A8W5rGM5ybaBXP0gRKAuzigZ1lyA=";
+  };
+
+  nativeBuildInputs = [
+    kpackage
+  ];
+
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    kpackagetool6  -i ./package --packageroot=$out/share/kwin/scripts || kpackagetool6 -u ./package --packageroot=$out/share/kwin/scripts
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "A KWin animation for windows moved or resized by programs or scripts ";
+    homepage = "https://github.com/peterfajdiga/kwin4_effect_geometry_change";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ eymeric ];
+    platforms = lib.platforms.all;
+  };
+})
