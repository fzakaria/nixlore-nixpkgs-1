From: "Ryan Gibb" <ryan@freumh.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hmrc-paye-tools: init at 24.1.24086.542
Date: Fri, 17 May 2024 22:52:50 +0000
Message-ID: <312536.patch.318ff3ae107a@nixpkgs.nixlore.dev>
In-Reply-To: <312536@nixpkgs.nixlore.dev>
References: <312536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312536/commits/318ff3ae107a473030d1baaf3c00d5e0d2fc6f2a
X-GitHub-Login: RyanGibb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hm/hmrc-paye-tools/package.nix | 82 +++++++++++++++++++++
 1 file changed, 82 insertions(+)
 create mode 100644 pkgs/by-name/hm/hmrc-paye-tools/package.nix

diff --git a/pkgs/by-name/hm/hmrc-paye-tools/package.nix b/pkgs/by-name/hm/hmrc-paye-tools/package.nix
new file mode 100644
index 000000000000..bc05caa2db7e
--- /dev/null
+++ b/pkgs/by-name/hm/hmrc-paye-tools/package.nix
@@ -0,0 +1,82 @@
+{ lib
+, stdenv
+, fetchurl
+, buildFHSEnv
+, unzip
+}:
+
+let
+  version = "24.1.24086.542";
+
+  installer = stdenv.mkDerivation rec {
+    name = "hmrc-paye-tools-installer";
+    inherit version;
+
+    src = fetchurl {
+      url = "https://www.gov.uk/government/uploads/uploaded/hmrc/payetools-rti-${version}-linux.zip";
+      hash = "sha256-QOW6Loqg001AcqWX/TOH6wvI2uAY4qNyFvQzCVEe8VU=";
+    };
+
+    dontUnpack = true;
+    dontInstall = true;
+
+    buildInputs = [ unzip ];
+
+    buildPhase = ''
+      mkdir -p $out/bin
+      unzip $src -d $out/bin
+      chmod +x $out/bin/*
+    '';
+  };
+
+  installerFHS = buildFHSEnv {
+    name = "hmrc-paye-tools-installer-fhs";
+    targetPkgs = pkgs: [ pkgs.glibc ];
+    runScript = "${installer}/bin/payetools-rti-${version}-linux";
+  };
+
+  package = stdenv.mkDerivation {
+    name = "hmrc-paye-tools";
+    inherit version;
+
+    dontUnpack = true;
+
+    buildPhase = ''
+      ${installerFHS}/bin/hmrc-paye-tools-installer-fhs --mode unattended --prefix prefix --check_for_updates 0
+      mv prefix $out
+    '';
+  };
+in buildFHSEnv {
+  name = "hmrc-paye-tools-fhs";
+
+  targetPkgs = pkgs: (with pkgs; [
+    glibc
+    zlib
+    fontconfig
+    glib
+    libpng
+    freetype
+    xorg.libSM
+    xorg.libICE
+    xorg.libXrender
+    xorg.libXext
+    xorg.libX11
+    xorg.libXt
+    xorg.libXau
+    gst_all_1.gstreamer
+    gst_all_1.gst-plugins-base
+    gst_all_1.gst-libav
+    gst_all_1.gst-vaapi
+    sqlite
+    libGL
+    gtk2
+  ]);
+  runScript = "${package}/rti.linux";
+
+  meta = with lib; {
+    description = "HMRC Basic PAYE Tools";
+    homepage = "https://www.gov.uk/basic-paye-tools";
+    license = licenses.unfree;
+    platforms = platforms.linux;
+  };
+}
