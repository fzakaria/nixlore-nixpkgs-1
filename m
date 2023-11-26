From: "Adrian Pistol" <vifino@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] roc-toolkit: 0.2.5 -> 0.3.0
Date: Sun, 26 Nov 2023 11:16:00 +0000
Message-ID: <270110.patch.a5eee0860d9a@nixpkgs.nixlore.dev>
In-Reply-To: <270110@nixpkgs.nixlore.dev>
References: <270110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270110/commits/a5eee0860d9a5ebaef38a8baf1262737767ea898
X-GitHub-Login: vifino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also moves to by-name.
---
 pkgs/by-name/ro/roc-toolkit/package.nix       | 71 +++++++++++++++++++
 .../libraries/audio/roc-toolkit/default.nix   | 71 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 71 insertions(+), 73 deletions(-)
 create mode 100644 pkgs/by-name/ro/roc-toolkit/package.nix
 delete mode 100644 pkgs/development/libraries/audio/roc-toolkit/default.nix

diff --git a/pkgs/by-name/ro/roc-toolkit/package.nix b/pkgs/by-name/ro/roc-toolkit/package.nix
new file mode 100644
index 000000000000..cbb580413c2b
--- /dev/null
+++ b/pkgs/by-name/ro/roc-toolkit/package.nix
@@ -0,0 +1,71 @@
+{ stdenv,
+  lib,
+  fetchFromGitHub,
+  scons,
+  ragel,
+  gengetopt,
+  pkg-config,
+  libuv,
+  openfecSupport ? true,
+  openfec,
+  speexdsp,
+  libunwindSupport ? true,
+  libunwind,
+  pulseaudioSupport ? true,
+  libpulseaudio,
+  opensslSupport ? true,
+  openssl,
+  soxSupport ? true,
+  sox
+}:
+
+stdenv.mkDerivation rec {
+  pname = "roc-toolkit";
+  version = "0.3.0";
+
+  outputs = [ "out" "dev" ];
+
+  src = fetchFromGitHub {
+    owner = "roc-streaming";
+    repo = "roc-toolkit";
+    rev = "v${version}";
+    hash = "sha256-tC0rjb3eDtEciUk0NmVye+N//Y/RFsi5d3kFS031y8I=";
+  };
+
+  nativeBuildInputs = [
+    scons
+    ragel
+    gengetopt
+    pkg-config
+  ];
+
+  propagatedBuildInputs = [
+    libuv
+    speexdsp
+  ] ++ lib.optional openfecSupport openfec
+    ++ lib.optional libunwindSupport libunwind
+    ++ lib.optional pulseaudioSupport libpulseaudio
+    ++ lib.optional opensslSupport openssl
+    ++ lib.optional soxSupport sox;
+
+  sconsFlags =
+    [ "--build=${stdenv.buildPlatform.config}"
+      "--host=${stdenv.hostPlatform.config}"
+      "--prefix=${placeholder "out"}" ] ++
+    lib.optional (!opensslSupport) "--disable-openssl" ++
+    lib.optional (!soxSupport) "--disable-sox" ++
+    lib.optional (!libunwindSupport) "--disable-libunwind" ++
+    lib.optional (!pulseaudioSupport) "--disable-pulseaudio" ++
+    (if (!openfecSupport)
+       then ["--disable-openfec"]
+       else [ "--with-libraries=${openfec}/lib"
+              "--with-openfec-includes=${openfec.dev}/include" ]);
+
+  meta = with lib; {
+    description = "Roc is a toolkit for real-time audio streaming over the network";
+    homepage = "https://github.com/roc-streaming/roc-toolkit";
+    license = licenses.mpl20;
+    maintainers = with maintainers; [ bgamari ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/development/libraries/audio/roc-toolkit/default.nix b/pkgs/development/libraries/audio/roc-toolkit/default.nix
deleted file mode 100644
index c2cdd5285aa3..000000000000
--- a/pkgs/development/libraries/audio/roc-toolkit/default.nix
+++ /dev/null
@@ -1,71 +0,0 @@
-{ stdenv,
-  lib,
-  fetchFromGitHub,
-  scons,
-  ragel,
-  gengetopt,
-  pkg-config,
-  libuv,
-  openfecSupport ? true,
-  openfec,
-  speexdsp,
-  libunwindSupport ? true,
-  libunwind,
-  pulseaudioSupport ? true,
-  libpulseaudio,
-  opensslSupport ? true,
-  openssl,
-  soxSupport ? true,
-  sox
-}:
-
-stdenv.mkDerivation rec {
-  pname = "roc-toolkit";
-  version = "0.2.5";
-
-  outputs = [ "out" "dev" ];
-
-  src = fetchFromGitHub {
-    owner = "roc-streaming";
-    repo = "roc-toolkit";
-    rev = "v${version}";
-    hash = "sha256-vosw4H3YTTCXdDOnQQYRNZgufPo1BxUtfg6jutArzTI=";
-  };
-
-  nativeBuildInputs = [
-    scons
-    ragel
-    gengetopt
-    pkg-config
-  ];
-
-  propagatedBuildInputs = [
-    libuv
-    speexdsp
-  ] ++ lib.optional openfecSupport openfec
-    ++ lib.optional libunwindSupport libunwind
-    ++ lib.optional pulseaudioSupport libpulseaudio
-    ++ lib.optional opensslSupport openssl
-    ++ lib.optional soxSupport sox;
-
-  sconsFlags =
-    [ "--build=${stdenv.buildPlatform.config}"
-      "--host=${stdenv.hostPlatform.config}"
-      "--prefix=${placeholder "out"}" ] ++
-    lib.optional (!opensslSupport) "--disable-openssl" ++
-    lib.optional (!soxSupport) "--disable-sox" ++
-    lib.optional (!libunwindSupport) "--disable-libunwind" ++
-    lib.optional (!pulseaudioSupport) "--disable-pulseaudio" ++
-    (if (!openfecSupport)
-       then ["--disable-openfec"]
-       else [ "--with-libraries=${openfec}/lib"
-              "--with-openfec-includes=${openfec.dev}/include" ]);
-
-  meta = with lib; {
-    description = "Roc is a toolkit for real-time audio streaming over the network";
-    homepage = "https://github.com/roc-streaming/roc-toolkit";
-    license = licenses.mpl20;
-    maintainers = with maintainers; [ bgamari ];
-    platforms = platforms.unix;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 10b74e08d521..3643351043ab 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12837,8 +12837,6 @@ with pkgs;
 
   rmtrash = callPackage ../tools/misc/rmtrash { };
 
-  roc-toolkit = callPackage ../development/libraries/audio/roc-toolkit { };
-
   rockbox-utility = libsForQt5.callPackage ../tools/misc/rockbox-utility { };
 
   rosegarden = libsForQt5.callPackage ../applications/audio/rosegarden { };
