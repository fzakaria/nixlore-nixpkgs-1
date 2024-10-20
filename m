From: "Julius de Bruijn" <julius@nauk.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bcache-tools: fix udev patch to use bash from explicit path
Date: Sun, 20 Oct 2024 14:23:08 +0000
Message-ID: <350030.patch.e0605c03698f@nixpkgs.nixlore.dev>
In-Reply-To: <350030@nixpkgs.nixlore.dev>
References: <350030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350030/commits/e0605c03698f978e8b67ed899e5920e3787c1be8
X-GitHub-Login: pimeys
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../filesystems/bcache-tools/bcache-udev-modern.patch      | 2 +-
 pkgs/tools/filesystems/bcache-tools/default.nix            | 7 +++++--
 2 files changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/filesystems/bcache-tools/bcache-udev-modern.patch b/pkgs/tools/filesystems/bcache-tools/bcache-udev-modern.patch
index bdf78dcc3cd4..1791f8a22bd1 100644
--- a/pkgs/tools/filesystems/bcache-tools/bcache-udev-modern.patch
+++ b/pkgs/tools/filesystems/bcache-tools/bcache-udev-modern.patch
@@ -24,7 +24,7 @@ index 9cc7f0d..6a52893 100644
  LABEL="bcache_backing_found"
  RUN{builtin}+="kmod load bcache"
 -RUN+="bcache-register $tempnode"
-+RUN+="/bin/sh -c 'echo $tempnode > /sys/fs/bcache/register_quiet'"
++RUN+="@shell@ -c 'echo $tempnode > /sys/fs/bcache/register_quiet'"
  LABEL="bcache_backing_end"
  
  # Cached devices: symlink
diff --git a/pkgs/tools/filesystems/bcache-tools/default.nix b/pkgs/tools/filesystems/bcache-tools/default.nix
index d73d17905432..84ecc7ebd9f5 100644
--- a/pkgs/tools/filesystems/bcache-tools/default.nix
+++ b/pkgs/tools/filesystems/bcache-tools/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchFromGitHub, pkg-config, util-linux, bash }:
+{ lib, stdenv, fetchFromGitHub, pkg-config, util-linux, bash, substituteAll }:
 
 stdenv.mkDerivation rec {
   pname = "bcache-tools";
@@ -26,7 +26,10 @@ stdenv.mkDerivation rec {
   '';
 
   patches = [
-    ./bcache-udev-modern.patch
+    (substituteAll {
+      src = ./bcache-udev-modern.patch;
+      shell = "${bash}/bin/sh";
+    })
     ./fix-static.patch
   ];
 
