From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] libcardiacarrest: migrate to by-name
Date: Fri, 04 Oct 2024 01:06:11 +0000
Message-ID: <346288.patch.a2cdceca5c0d@nixpkgs.nixlore.dev>
In-Reply-To: <346288@nixpkgs.nixlore.dev>
References: <346288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346288/commits/a2cdceca5c0da287861919a5340ab3542b710a38
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libcardiacarrest/package.nix | 58 ++++++++++++++++++++
 pkgs/misc/libcardiacarrest/default.nix       | 58 --------------------
 pkgs/top-level/all-packages.nix              |  2 -
 3 files changed, 58 insertions(+), 60 deletions(-)
 create mode 100644 pkgs/by-name/li/libcardiacarrest/package.nix
 delete mode 100644 pkgs/misc/libcardiacarrest/default.nix

diff --git a/pkgs/by-name/li/libcardiacarrest/package.nix b/pkgs/by-name/li/libcardiacarrest/package.nix
new file mode 100644
index 000000000000..83b87ce3e2a0
--- /dev/null
+++ b/pkgs/by-name/li/libcardiacarrest/package.nix
@@ -0,0 +1,58 @@
+{
+  lib,
+  fetchFromGitHub,
+  glib,
+  libpulseaudio,
+  pkg-config,
+  stdenv,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "libcardiacarrest";
+  version = "12.2.8"; # <PA API version>.<version>
+
+  src = fetchFromGitHub {
+    owner = "oxij";
+    repo = "libcardiacarrest";
+    rev = "d89639f5b2d298cf74af26880f5ebf50e645166d";
+    sha256 = "0vrigwcw3g8zknqyznv6y3437ahn1w00gv3d303smmygr0p8bd94";
+  };
+
+  outputs = [
+    "out"
+    "dev"
+  ];
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [ glib ];
+
+  makeFlags = [ "PREFIX=$(out)" ];
+
+  postInstall = ''
+    moveToOutput $out/include $dev
+    moveToOutput $out/lib/pkgconfig $dev
+    moveToOutput $out/lib/cmake $dev
+  '';
+
+  meta =
+    with lib;
+    src.meta
+    // {
+      description = "Trivial implementation of libpulse PulseAudio library API";
+      longDescription = ''
+        libcardiacarrest is a trivial implementation of libpulse
+        PulseAudio library API that unconditionally (but gracefully)
+        fails to connect to the PulseAudio daemon and does nothing else.
+
+        apulse and pressureaudio (which uses apulse internally) are an
+        inspiration for this but unlike those two projects
+        libcardiacarrest is not an emulation layer, all it does is it
+        gracefully fails to provide the requested PulseAudio service
+        hoping the application would try something else (e.g. ALSA or
+        JACK).
+      '';
+      license = libpulseaudio.meta.license; # "same as PA headers"
+      maintainers = [ maintainers.oxij ]; # also the author
+    };
+}
diff --git a/pkgs/misc/libcardiacarrest/default.nix b/pkgs/misc/libcardiacarrest/default.nix
deleted file mode 100644
index 83b87ce3e2a0..000000000000
--- a/pkgs/misc/libcardiacarrest/default.nix
+++ /dev/null
@@ -1,58 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  glib,
-  libpulseaudio,
-  pkg-config,
-  stdenv,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "libcardiacarrest";
-  version = "12.2.8"; # <PA API version>.<version>
-
-  src = fetchFromGitHub {
-    owner = "oxij";
-    repo = "libcardiacarrest";
-    rev = "d89639f5b2d298cf74af26880f5ebf50e645166d";
-    sha256 = "0vrigwcw3g8zknqyznv6y3437ahn1w00gv3d303smmygr0p8bd94";
-  };
-
-  outputs = [
-    "out"
-    "dev"
-  ];
-
-  nativeBuildInputs = [ pkg-config ];
-
-  buildInputs = [ glib ];
-
-  makeFlags = [ "PREFIX=$(out)" ];
-
-  postInstall = ''
-    moveToOutput $out/include $dev
-    moveToOutput $out/lib/pkgconfig $dev
-    moveToOutput $out/lib/cmake $dev
-  '';
-
-  meta =
-    with lib;
-    src.meta
-    // {
-      description = "Trivial implementation of libpulse PulseAudio library API";
-      longDescription = ''
-        libcardiacarrest is a trivial implementation of libpulse
-        PulseAudio library API that unconditionally (but gracefully)
-        fails to connect to the PulseAudio daemon and does nothing else.
-
-        apulse and pressureaudio (which uses apulse internally) are an
-        inspiration for this but unlike those two projects
-        libcardiacarrest is not an emulation layer, all it does is it
-        gracefully fails to provide the requested PulseAudio service
-        hoping the application would try something else (e.g. ALSA or
-        JACK).
-      '';
-      license = libpulseaudio.meta.license; # "same as PA headers"
-      maintainers = [ maintainers.oxij ]; # also the author
-    };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4276f44fbbe9..100b063a246f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -24905,8 +24905,6 @@ with pkgs;
     libOnly = true;
   };
 
-  libcardiacarrest = callPackage ../misc/libcardiacarrest { };
-
   pulseeffects-legacy = callPackage ../applications/audio/pulseeffects-legacy { };
 
   tomcat-native = callPackage ../servers/http/tomcat/tomcat-native.nix { };
