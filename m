From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] kdePackages.karousel: init at 0.9.4
Date: Fri, 16 Aug 2024 06:42:29 +0000
Message-ID: <335040.patch.32109a4116bf@nixpkgs.nixlore.dev>
In-Reply-To: <335040@nixpkgs.nixlore.dev>
References: <335040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335040/commits/32109a4116bfb4bb07046eafebb344675f27f378
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/default.nix                      |  4 +-
 pkgs/kde/third-party/karousel/default.nix | 49 +++++++++++++++++++++++
 2 files changed, 52 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/kde/third-party/karousel/default.nix

diff --git a/pkgs/kde/default.nix b/pkgs/kde/default.nix
index 6f80e4eaadb4..0890c7e96376 100644
--- a/pkgs/kde/default.nix
+++ b/pkgs/kde/default.nix
@@ -61,7 +61,6 @@
       libmediawiki = null;
 
       alpaka = self.callPackage ./misc/alpaka {};
-      applet-window-buttons6 = self.callPackage ./third-party/applet-window-buttons6 {};
       kdiagram = self.callPackage ./misc/kdiagram {};
       kdsoap-ws-discovery-client = self.callPackage ./misc/kdsoap-ws-discovery-client {};
       kirigami-addons = self.callPackage ./misc/kirigami-addons {};
@@ -78,6 +77,9 @@
       phonon-vlc = self.callPackage ./misc/phonon-vlc {};
       polkit-qt-1 = self.callPackage ./misc/polkit-qt-1 {};
       pulseaudio-qt = self.callPackage ./misc/pulseaudio-qt {};
+
+      applet-window-buttons6 = self.callPackage ./third-party/applet-window-buttons6 {};
+      karousel = self.callPackage ./third-party/karousel {};
     }
   );
 in
diff --git a/pkgs/kde/third-party/karousel/default.nix b/pkgs/kde/third-party/karousel/default.nix
new file mode 100644
index 000000000000..ebaf37cfa3a6
--- /dev/null
+++ b/pkgs/kde/third-party/karousel/default.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  kpackage,
+  kwin,
+  nodejs,
+  typescript,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "karousel";
+  version = "0.9.4";
+
+  src = fetchFromGitHub {
+    owner = "peterfajdiga";
+    repo = "karousel";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-L6N1TCvc9AoTTJrAnO68lbSZq8M668BHAU7ynNzoTn8=";
+  };
+
+  postPatch = ''
+    patchShebangs run-ts.sh
+  '';
+
+  nativeBuildInputs = [
+    kpackage
+    nodejs
+    typescript
+  ];
+  buildInputs = [ kwin ];
+  dontWrapQtApps = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    kpackagetool6 --type=KWin/Script --install=./package --packageroot=$out/share/kwin/scripts
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Scrollable tiling Kwin script";
+    homepage = "https://github.com/peterfajdiga/karousel";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ k900 ];
+    platforms = lib.platforms.all;
+  };
+})
