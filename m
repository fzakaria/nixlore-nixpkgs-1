From: "nicoo" <nicoo@mur.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] bees: flatten derivation
Date: Mon, 19 Aug 2024 16:11:14 +0000
Message-ID: <335848.patch.01e04f8d8124@nixpkgs.nixlore.dev>
In-Reply-To: <335848@nixpkgs.nixlore.dev>
References: <335848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335848/commits/01e04f8d812426639c2be5d9d5ce7f5a0ab8b63c
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `runCommand` wrapper hid the drv's metadata.
---
 pkgs/tools/filesystems/bees/default.nix | 107 +++++++++++-------------
 1 file changed, 49 insertions(+), 58 deletions(-)

diff --git a/pkgs/tools/filesystems/bees/default.nix b/pkgs/tools/filesystems/bees/default.nix
index 1dbb62ccb1b2..a955385c2183 100644
--- a/pkgs/tools/filesystems/bees/default.nix
+++ b/pkgs/tools/filesystems/bees/default.nix
@@ -1,6 +1,5 @@
 { lib
 , stdenv
-, runCommand
 , fetchFromGitHub
 , bash
 , btrfs-progs
@@ -10,73 +9,65 @@
 , nixosTests
 }:
 
-let
+stdenv.mkDerivation rec {
+  pname = "bees";
+  version = "0.10";
 
-  bees = stdenv.mkDerivation rec {
-    pname = "bees";
-    version = "0.10";
-
-    src = fetchFromGitHub {
-      owner = "Zygo";
-      repo = "bees";
-      rev = "v${version}";
-      hash = "sha256-f3P3BEd8uO6QOZ1/2hBzdcuOSggYvHxW3g9pGftKO8g=";
-    };
-
-    buildInputs = [
-      btrfs-progs # for btrfs/ioctl.h
-      util-linux # for uuid.h
-    ];
+  src = fetchFromGitHub {
+    owner = "Zygo";
+    repo = "bees";
+    rev = "v${version}";
+    hash = "sha256-f3P3BEd8uO6QOZ1/2hBzdcuOSggYvHxW3g9pGftKO8g=";
+  };
 
-    nativeBuildInputs = [
-      python3Packages.markdown # documentation build
-    ];
+  buildInputs = [
+    btrfs-progs # for btrfs/ioctl.h
+    util-linux # for uuid.h
+  ];
 
-    preBuild = ''
-      git() { if [[ $1 = describe ]]; then echo ${version}; else command git "$@"; fi; }
-      export -f git
-    '';
+  nativeBuildInputs = [
+    python3Packages.markdown # documentation build
+  ];
 
-    postBuild = ''
-      unset -f git
-    '';
+  preBuild = ''
+    git() { if [[ $1 = describe ]]; then echo ${version}; else command git "$@"; fi; }
+    export -f git
+  '';
 
-    buildFlags = [
-      "ETC_PREFIX=/var/run/bees/configs"
-    ];
+  postBuild = ''
+    unset -f git
+  '';
 
-    makeFlags = [
-      "SHELL=bash"
-      "PREFIX=$(out)"
-      "ETC_PREFIX=$(out)/etc"
-      "BEES_VERSION=${version}"
-      "SYSTEMD_SYSTEM_UNIT_DIR=$(out)/etc/systemd/system"
-    ];
+  inherit bash bees coreutils;
+  utillinux = util-linux;
+  btrfsProgs = btrfs-progs;
+  postInstall = ''
+    substituteAll ${./bees-service-wrapper} "$out"/bin/bees-service-wrapper
+    chmod +x "$out"/bin/bees-service-wrapper
+  '';
 
-    meta = with lib; {
-      homepage = "https://github.com/Zygo/bees";
-      description = "Block-oriented BTRFS deduplication service";
-      longDescription = "Best-Effort Extent-Same: bees finds not just identical files, but also identical extents within files that differ";
-      license = licenses.gpl3;
-      platforms = platforms.linux;
-      maintainers = with maintainers; [ chaduffy ];
-    };
-  };
+  buildFlags = [
+    "ETC_PREFIX=/var/run/bees/configs"
+  ];
 
-in
+  makeFlags = [
+    "SHELL=bash"
+    "PREFIX=$(out)"
+    "ETC_PREFIX=$(out)/etc"
+    "BEES_VERSION=${version}"
+    "SYSTEMD_SYSTEM_UNIT_DIR=$(out)/etc/systemd/system"
+  ];
 
-(runCommand "bees-service"
-  {
-    inherit bash bees coreutils;
-    utillinux = util-linux; # needs to be a valid shell variable name
-    btrfsProgs = btrfs-progs; # needs to be a valid shell variable name
-  } ''
-  mkdir -p -- "$out/bin"
-  substituteAll ${./bees-service-wrapper} "$out"/bin/bees-service-wrapper
-  chmod +x "$out"/bin/bees-service-wrapper
-  ln -s ${bees}/bin/beesd "$out"/bin/beesd
-'').overrideAttrs {
   passthru.tests = {
     smoke-test = nixosTests.bees;
   };
+
+  meta = with lib; {
+    homepage = "https://github.com/Zygo/bees";
+    description = "Block-oriented BTRFS deduplication service";
+    longDescription = "Best-Effort Extent-Same: bees finds not just identical files, but also identical extents within files that differ";
+    license = licenses.gpl3;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ chaduffy ];
+  };
 }
