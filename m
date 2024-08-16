From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kdePackages.kzones: init at 0.8
Date: Fri, 16 Aug 2024 06:42:30 +0000
Message-ID: <335040.patch.3f73cc2cf6dc@nixpkgs.nixlore.dev>
In-Reply-To: <335040@nixpkgs.nixlore.dev>
References: <335040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335040/commits/3f73cc2cf6dcbe24ef3318d0575ca9d444fb1eb7
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/default.nix                    |  1 +
 pkgs/kde/third-party/kzones/default.nix | 45 +++++++++++++++++++++++++
 2 files changed, 46 insertions(+)
 create mode 100644 pkgs/kde/third-party/kzones/default.nix

diff --git a/pkgs/kde/default.nix b/pkgs/kde/default.nix
index 0890c7e96376..607b54d17c23 100644
--- a/pkgs/kde/default.nix
+++ b/pkgs/kde/default.nix
@@ -80,6 +80,7 @@
 
       applet-window-buttons6 = self.callPackage ./third-party/applet-window-buttons6 {};
       karousel = self.callPackage ./third-party/karousel {};
+      kzones = self.callPackage ./third-party/kzones {};
     }
   );
 in
diff --git a/pkgs/kde/third-party/kzones/default.nix b/pkgs/kde/third-party/kzones/default.nix
new file mode 100644
index 000000000000..a53d88af099a
--- /dev/null
+++ b/pkgs/kde/third-party/kzones/default.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  kpackage,
+  kwin,
+  zip,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "kzones";
+  version = "0.8";
+
+  src = fetchFromGitHub {
+    owner = "gerritdevriese";
+    repo = "kzones";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-6cZJEcvynlP9nXyBKRst8Bca0d8Mh51ft7ocRrgCV7w=";
+  };
+
+  nativeBuildInputs = [
+    kpackage
+    zip
+  ];
+  buildInputs = [ kwin ];
+  dontWrapQtApps = true;
+
+  buildFlags = [ "build" ];
+
+  installPhase = ''
+    runHook preInstall
+
+    kpackagetool6 --type=KWin/Script --install=kzones.kwinscript --packageroot=$out/share/kwin/scripts
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "KDE KWin Script for snapping windows into zones";
+    homepage = "https://github.com/gerritdevriese/kzones/";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ k900 ];
+    platforms = lib.platforms.all;
+  };
+})
