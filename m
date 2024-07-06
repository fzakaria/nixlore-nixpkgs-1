From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] mbrola: move to by-name
Date: Sat, 06 Jul 2024 21:45:31 +0000
Message-ID: <325124.patch.a779c264fa17@nixpkgs.nixlore.dev>
In-Reply-To: <325124@nixpkgs.nixlore.dev>
References: <325124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325124/commits/a779c264fa178b5c1714c98c6af6bee2edce77c9
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/mbrola/default.nix | 52 ----------------------
 pkgs/by-name/mb/mbrola/package.nix         | 52 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix            |  2 -
 3 files changed, 52 insertions(+), 54 deletions(-)
 delete mode 100644 pkgs/applications/audio/mbrola/default.nix
 create mode 100644 pkgs/by-name/mb/mbrola/package.nix

diff --git a/pkgs/applications/audio/mbrola/default.nix b/pkgs/applications/audio/mbrola/default.nix
deleted file mode 100644
index 18f1bb336993..000000000000
--- a/pkgs/applications/audio/mbrola/default.nix
+++ /dev/null
@@ -1,52 +0,0 @@
-{ stdenv, lib, fetchFromGitHub, runCommandLocal, mbrola-voices }:
-
-let
-  pname = "mbrola";
-  version = "3.3";
-
-  meta = with lib; {
-    license = licenses.agpl3Plus;
-    maintainers = with maintainers; [ davidak ];
-    platforms = platforms.all;
-    description = "Speech synthesizer based on the concatenation of diphones";
-    homepage = "https://github.com/numediart/MBROLA";
-  };
-
-  bin = stdenv.mkDerivation {
-    pname = "${pname}-bin";
-    inherit version;
-
-    src = fetchFromGitHub {
-      owner = "numediart";
-      repo = "MBROLA";
-      rev = version;
-      sha256 = "1w86gv6zs2cbr0731n49z8v6xxw0g8b0hzyv2iqb9mqcfh38l8zy";
-    };
-
-    # required for cross compilation
-    makeFlags = [ "CC=${stdenv.cc.targetPrefix}cc" ];
-
-    installPhase = ''
-      runHook preInstall
-      install -D Bin/mbrola $out/bin/mbrola
-      rm -rf $out/share/mbrola/voices/*
-      runHook postInstall
-    '';
-
-    meta = meta // {
-      description = "Speech synthesizer based on the concatenation of diphones (binary only)";
-    };
-  };
-
-in
-  runCommandLocal
-    "${pname}-${version}"
-    {
-      inherit pname version meta;
-    }
-    ''
-      mkdir -p "$out/share/mbrola"
-      ln -s '${mbrola-voices}/share' "$out/share"
-      ln -s '${bin}/bin' "$out/"
-    ''
-
diff --git a/pkgs/by-name/mb/mbrola/package.nix b/pkgs/by-name/mb/mbrola/package.nix
new file mode 100644
index 000000000000..18f1bb336993
--- /dev/null
+++ b/pkgs/by-name/mb/mbrola/package.nix
@@ -0,0 +1,52 @@
+{ stdenv, lib, fetchFromGitHub, runCommandLocal, mbrola-voices }:
+
+let
+  pname = "mbrola";
+  version = "3.3";
+
+  meta = with lib; {
+    license = licenses.agpl3Plus;
+    maintainers = with maintainers; [ davidak ];
+    platforms = platforms.all;
+    description = "Speech synthesizer based on the concatenation of diphones";
+    homepage = "https://github.com/numediart/MBROLA";
+  };
+
+  bin = stdenv.mkDerivation {
+    pname = "${pname}-bin";
+    inherit version;
+
+    src = fetchFromGitHub {
+      owner = "numediart";
+      repo = "MBROLA";
+      rev = version;
+      sha256 = "1w86gv6zs2cbr0731n49z8v6xxw0g8b0hzyv2iqb9mqcfh38l8zy";
+    };
+
+    # required for cross compilation
+    makeFlags = [ "CC=${stdenv.cc.targetPrefix}cc" ];
+
+    installPhase = ''
+      runHook preInstall
+      install -D Bin/mbrola $out/bin/mbrola
+      rm -rf $out/share/mbrola/voices/*
+      runHook postInstall
+    '';
+
+    meta = meta // {
+      description = "Speech synthesizer based on the concatenation of diphones (binary only)";
+    };
+  };
+
+in
+  runCommandLocal
+    "${pname}-${version}"
+    {
+      inherit pname version meta;
+    }
+    ''
+      mkdir -p "$out/share/mbrola"
+      ln -s '${mbrola-voices}/share' "$out/share"
+      ln -s '${bin}/bin' "$out/"
+    ''
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fe2643e23e67..8d3e3f18561b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -32389,8 +32389,6 @@ with pkgs;
 
   mblaze = callPackage ../applications/networking/mailreaders/mblaze { };
 
-  mbrola = callPackage ../applications/audio/mbrola { };
-
   mcpp = callPackage ../development/compilers/mcpp { };
 
   mda_lv2 = callPackage ../applications/audio/mda-lv2 { };
