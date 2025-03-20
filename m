From: "Julien Malka" <julien@malka.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xz-after-bootstrap: init at & 5.6.4 add to release blockers
Date: Thu, 20 Mar 2025 13:30:58 +0000
Message-ID: <391569.patch.f8a7c481392a@nixpkgs.nixlore.dev>
In-Reply-To: <391569@nixpkgs.nixlore.dev>
References: <391569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391569/commits/f8a7c481392accbf550ee500ccd95dc3b521d56d
X-GitHub-Login: JulienMalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The idea here is to rebuild xz after the bootstrap from trusted
sources. Given that xz is reproducible, if it doesn't produce the same
results as the xz built during the bootstrap, something is wrong.
---
 nixos/release-small.nix                       |  1 +
 .../compression/xz/xz-after-bootstrap.nix     | 85 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  1 +
 3 files changed, 87 insertions(+)
 create mode 100644 pkgs/tools/compression/xz/xz-after-bootstrap.nix

diff --git a/nixos/release-small.nix b/nixos/release-small.nix
index ec0490427139..b61b922c33d7 100644
--- a/nixos/release-small.nix
+++ b/nixos/release-small.nix
@@ -99,6 +99,7 @@ rec {
       mariadb
       nginx
       nodejs
+      xz-after-bootstrap
       openssh
       opensshTest
       php
diff --git a/pkgs/tools/compression/xz/xz-after-bootstrap.nix b/pkgs/tools/compression/xz/xz-after-bootstrap.nix
new file mode 100644
index 000000000000..66d4e6148793
--- /dev/null
+++ b/pkgs/tools/compression/xz/xz-after-bootstrap.nix
@@ -0,0 +1,85 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  automake,
+  autoconf,
+  perl,
+  libtool,
+  gettext,
+  perl538Packages,
+  xz,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xz";
+  version = xz.version;
+
+  src = fetchFromGitHub {
+    owner = "tukaani-project";
+    repo = "xz";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-Xp1uLtQIoOG/qVLpq5D/KFmTOJ0+mNkNclyuJsvlUbE=";
+  };
+
+  strictDeps = true;
+
+  outputs = [
+    "bin"
+    "dev"
+    "out"
+    "man"
+    "doc"
+  ];
+
+  enableParallelBuilding = true;
+
+  doCheck = true;
+
+  nativeBuildInputs = [
+    gettext
+    libtool
+    automake
+    autoconf
+    perl
+    perl538Packages.Po4a
+  ];
+
+  preConfigure = ''
+    ./autogen.sh
+  '';
+
+  postPhases = [ "compareArtifacts" ];
+
+  compareArtifacts = ''
+    diff $out/lib/liblzma.so ${xz.out}/lib/liblzma.so
+  '';
+
+  meta = with lib; {
+    changelog = "https://github.com/tukaani-project/xz/releases/tag/v${finalAttrs.version}";
+    description = "General-purpose data compression software, successor of LZMA";
+    homepage = "https://tukaani.org/xz/";
+    longDescription = ''
+      XZ Utils is free general-purpose data compression software with high
+      compression ratio.  XZ Utils were written for POSIX-like systems,
+      but also work on some not-so-POSIX systems.  XZ Utils are the
+      successor to LZMA Utils.
+
+      The core of the XZ Utils compression code is based on LZMA SDK, but
+      it has been modified quite a lot to be suitable for XZ Utils.  The
+      primary compression algorithm is currently LZMA2, which is used
+      inside the .xz container format.  With typical files, XZ Utils
+      create 30 % smaller output than gzip and 15 % smaller output than
+      bzip2.
+
+      Note that this is the version built after the bootstrap of nixpkgs.
+    '';
+    license = with licenses; [
+      gpl2Plus
+      lgpl21Plus
+    ];
+    maintainers = with maintainers; [ julienmalka ];
+    platforms = platforms.all;
+    pkgConfigModules = [ "liblzma" ];
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 093dff485087..ed6ad9be74c4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4106,6 +4106,7 @@ with pkgs;
   liquidctl = with python3Packages; toPythonApplication liquidctl;
 
   xz = callPackage ../tools/compression/xz { };
+  xz-after-bootstrap = callPackage ../tools/compression/xz/xz-after-bootstrap.nix { };
 
   madlang = haskell.lib.compose.justStaticExecutables haskellPackages.madlang;
 
