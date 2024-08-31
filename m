From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] iotools: Move package definition into by-name directory
Date: Sat, 31 Aug 2024 19:41:34 +0000
Message-ID: <338674.patch.584e028d6fb8@nixpkgs.nixlore.dev>
In-Reply-To: <338674@nixpkgs.nixlore.dev>
References: <338674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338674/commits/584e028d6fb8632c01cf5b52301f2cbd30f0919d
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 pkgs/by-name/io/iotools/package.nix | 36 +++++++++++++++++++++++++++++
 pkgs/tools/misc/iotools/default.nix | 36 -----------------------------
 pkgs/top-level/all-packages.nix     |  2 --
 3 files changed, 36 insertions(+), 38 deletions(-)
 create mode 100644 pkgs/by-name/io/iotools/package.nix
 delete mode 100644 pkgs/tools/misc/iotools/default.nix

diff --git a/pkgs/by-name/io/iotools/package.nix b/pkgs/by-name/io/iotools/package.nix
new file mode 100644
index 000000000000..17330d9c19cb
--- /dev/null
+++ b/pkgs/by-name/io/iotools/package.nix
@@ -0,0 +1,36 @@
+{ stdenv, lib, fetchFromGitHub }:
+
+stdenv.mkDerivation rec {
+  pname = "iotools";
+  version = "unstable-2017-12-11";
+
+  src = fetchFromGitHub {
+    owner = "adurbin";
+    repo = pname;
+    rev = "18949fdc4dedb1da3f51ee83a582b112fb9f2c71";
+    sha256 = "0vymnah44d5bzsjhfmxkcrlrikkp0db22k7a1s8bknz7glk9fldn";
+  };
+
+  makeFlags = [ "DEBUG=0" "STATIC=0" ];
+
+  installPhase = ''
+    install -Dm755 iotools -t $out/bin
+  '';
+
+  meta = with lib; {
+    description = "Set of simple command line tools which allow access to
+      hardware device registers";
+    longDescription = ''
+      Provides a set of simple command line tools which allow access to
+      hardware device registers. Supported register interfaces include PCI,
+      IO, memory mapped IO, SMBus, CPUID, and MSR. Also included are some
+      utilities which allow for simple arithmetic, logical, and other
+      operations.
+    '';
+    homepage = "https://github.com/adurbin/iotools";
+    license = licenses.gpl2Only;
+    maintainers = with maintainers; [ felixsinger ];
+    platforms = [ "x86_64-linux" "i686-linux" ];
+    mainProgram = "iotools";
+  };
+}
diff --git a/pkgs/tools/misc/iotools/default.nix b/pkgs/tools/misc/iotools/default.nix
deleted file mode 100644
index 17330d9c19cb..000000000000
--- a/pkgs/tools/misc/iotools/default.nix
+++ /dev/null
@@ -1,36 +0,0 @@
-{ stdenv, lib, fetchFromGitHub }:
-
-stdenv.mkDerivation rec {
-  pname = "iotools";
-  version = "unstable-2017-12-11";
-
-  src = fetchFromGitHub {
-    owner = "adurbin";
-    repo = pname;
-    rev = "18949fdc4dedb1da3f51ee83a582b112fb9f2c71";
-    sha256 = "0vymnah44d5bzsjhfmxkcrlrikkp0db22k7a1s8bknz7glk9fldn";
-  };
-
-  makeFlags = [ "DEBUG=0" "STATIC=0" ];
-
-  installPhase = ''
-    install -Dm755 iotools -t $out/bin
-  '';
-
-  meta = with lib; {
-    description = "Set of simple command line tools which allow access to
-      hardware device registers";
-    longDescription = ''
-      Provides a set of simple command line tools which allow access to
-      hardware device registers. Supported register interfaces include PCI,
-      IO, memory mapped IO, SMBus, CPUID, and MSR. Also included are some
-      utilities which allow for simple arithmetic, logical, and other
-      operations.
-    '';
-    homepage = "https://github.com/adurbin/iotools";
-    license = licenses.gpl2Only;
-    maintainers = with maintainers; [ felixsinger ];
-    platforms = [ "x86_64-linux" "i686-linux" ];
-    mainProgram = "iotools";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b005d902b096..3f7e819ad936 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5414,8 +5414,6 @@ with pkgs;
 
   iotas = callPackage ../applications/office/iotas { };
 
-  iotools = callPackage ../tools/misc/iotools { };
-
   jellycli = callPackage ../applications/audio/jellycli { };
 
   jellyfin-ffmpeg = callPackage ../development/libraries/jellyfin-ffmpeg { };
