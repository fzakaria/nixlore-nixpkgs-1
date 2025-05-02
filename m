From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dvdisaster: fix build
Date: Fri, 02 May 2025 17:21:21 +0000
Message-ID: <403685.patch.9bbd3da16845@nixpkgs.nixlore.dev>
In-Reply-To: <403685@nixpkgs.nixlore.dev>
References: <403685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403685/commits/9bbd3da168450b778bae816a034a72431086a183
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dv/dvdisaster/gcc14-fix.patch | 10 ++++++++++
 pkgs/by-name/dv/dvdisaster/package.nix     |  1 +
 2 files changed, 11 insertions(+)
 create mode 100644 pkgs/by-name/dv/dvdisaster/gcc14-fix.patch

diff --git a/pkgs/by-name/dv/dvdisaster/gcc14-fix.patch b/pkgs/by-name/dv/dvdisaster/gcc14-fix.patch
new file mode 100644
index 000000000000..95c6925eec37
--- /dev/null
+++ b/pkgs/by-name/dv/dvdisaster/gcc14-fix.patch
@@ -0,0 +1,10 @@
+diff --git a/scripts/bash-based-configure b/scripts/bash-based-configure
+--- a/scripts/bash-based-configure
++++ b/scripts/bash-based-configure
+@@ -1364,6 +1364,7 @@ EOF
+ 
+    cat >conftest.c <<EOF
+ #include <glib.h>
++#include <stdio.h>
+ int main(int argc, char *argv[])
+ { g_malloc(1024); 
diff --git a/pkgs/by-name/dv/dvdisaster/package.nix b/pkgs/by-name/dv/dvdisaster/package.nix
index c5e2921ce507..d654c0fb377c 100644
--- a/pkgs/by-name/dv/dvdisaster/package.nix
+++ b/pkgs/by-name/dv/dvdisaster/package.nix
@@ -32,6 +32,7 @@ stdenv.mkDerivation rec {
   patches = lib.optionals enableSoftening [
     ./encryption.patch
     ./dvdrom.patch
+    ./gcc14-fix.patch
   ];
 
   postPatch = ''
