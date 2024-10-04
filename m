From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] hsphfpd: migrate to by-name
Date: Fri, 04 Oct 2024 02:18:14 +0000
Message-ID: <346301.patch.b80f11598df7@nixpkgs.nixlore.dev>
In-Reply-To: <346301@nixpkgs.nixlore.dev>
References: <346301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346301/commits/b80f11598df7692ba6e3ffc79124e438a20d2c8b
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hs/hsphfpd/package.nix | 46 +++++++++++++++++++++++++++++
 pkgs/servers/pulseaudio/hsphfpd.nix | 46 -----------------------------
 pkgs/top-level/all-packages.nix     |  2 --
 3 files changed, 46 insertions(+), 48 deletions(-)
 create mode 100644 pkgs/by-name/hs/hsphfpd/package.nix
 delete mode 100644 pkgs/servers/pulseaudio/hsphfpd.nix

diff --git a/pkgs/by-name/hs/hsphfpd/package.nix b/pkgs/by-name/hs/hsphfpd/package.nix
new file mode 100644
index 000000000000..bcb3934fb7b7
--- /dev/null
+++ b/pkgs/by-name/hs/hsphfpd/package.nix
@@ -0,0 +1,46 @@
+{ lib, stdenv, fetchFromGitHub, makeWrapper, perlPackages }:
+
+let
+  perlLibs = with perlPackages; [ NetDBus XMLTwig XMLParser ];
+in
+stdenv.mkDerivation {
+  pname = "hsphfpd";
+  version = "2020-12-05";
+
+  src = fetchFromGitHub {
+    owner = "pali";
+    repo = "hsphfpd-prototype";
+    rev = "d294d064879591e9570ca3f444fa3eee2f269df8";
+    sha256 = "0pm5rbsfrm04hnifzdmsyz17rjk8h9h6d19jaikjc5y36z03xf1c";
+  };
+
+  nativeBuildInputs = [ makeWrapper ];
+  buildInputs = [ perlPackages.perl ];
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/share/dbus-1/system.d
+    cp org.hsphfpd.conf $out/share/dbus-1/system.d
+
+    mkdir -p $out/bin
+    cp *.pl $out/bin
+
+    runHook postInstall
+  '';
+
+  postFixup = ''
+    for f in $out/bin/*.pl; do
+      wrapProgram "$f" --set PERL5LIB "${perlPackages.makePerlPath perlLibs}"
+    done
+  '';
+
+  meta = with lib; {
+    description = "Bluetooth HSP/HFP daemon";
+    homepage = "https://github.com/pali/hsphfpd-prototype";
+    license = licenses.artistic1;
+    maintainers = with maintainers; [ gebner ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/servers/pulseaudio/hsphfpd.nix b/pkgs/servers/pulseaudio/hsphfpd.nix
deleted file mode 100644
index bcb3934fb7b7..000000000000
--- a/pkgs/servers/pulseaudio/hsphfpd.nix
+++ /dev/null
@@ -1,46 +0,0 @@
-{ lib, stdenv, fetchFromGitHub, makeWrapper, perlPackages }:
-
-let
-  perlLibs = with perlPackages; [ NetDBus XMLTwig XMLParser ];
-in
-stdenv.mkDerivation {
-  pname = "hsphfpd";
-  version = "2020-12-05";
-
-  src = fetchFromGitHub {
-    owner = "pali";
-    repo = "hsphfpd-prototype";
-    rev = "d294d064879591e9570ca3f444fa3eee2f269df8";
-    sha256 = "0pm5rbsfrm04hnifzdmsyz17rjk8h9h6d19jaikjc5y36z03xf1c";
-  };
-
-  nativeBuildInputs = [ makeWrapper ];
-  buildInputs = [ perlPackages.perl ];
-  dontBuild = true;
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/share/dbus-1/system.d
-    cp org.hsphfpd.conf $out/share/dbus-1/system.d
-
-    mkdir -p $out/bin
-    cp *.pl $out/bin
-
-    runHook postInstall
-  '';
-
-  postFixup = ''
-    for f in $out/bin/*.pl; do
-      wrapProgram "$f" --set PERL5LIB "${perlPackages.makePerlPath perlLibs}"
-    done
-  '';
-
-  meta = with lib; {
-    description = "Bluetooth HSP/HFP daemon";
-    homepage = "https://github.com/pali/hsphfpd-prototype";
-    license = licenses.artistic1;
-    maintainers = with maintainers; [ gebner ];
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0e4587a36510..bc43e4fd3a47 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -24764,8 +24764,6 @@ with pkgs;
 
   # PulseAudio daemons
 
-  hsphfpd = callPackage ../servers/pulseaudio/hsphfpd.nix { };
-
   qpaeq = libsForQt5.callPackage ../servers/pulseaudio/qpaeq.nix { };
 
   pulseaudioFull = pulseaudio.override {
