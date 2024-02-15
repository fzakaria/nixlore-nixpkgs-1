From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] freenginx: init at 1.24.0
Date: Thu, 15 Feb 2024 10:15:27 +0000
Message-ID: <289006.patch.350d22d28a14@nixpkgs.nixlore.dev>
In-Reply-To: <289006@nixpkgs.nixlore.dev>
References: <289006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289006/commits/350d22d28a1411c528a5bdc060db925dbd7a2210
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/http/nginx/generic.nix     | 14 ++++++++++----
 pkgs/servers/http/nginx/stable-free.nix |  8 ++++++++
 pkgs/top-level/all-packages.nix         | 11 +++++++++++
 3 files changed, 29 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/servers/http/nginx/stable-free.nix

diff --git a/pkgs/servers/http/nginx/generic.nix b/pkgs/servers/http/nginx/generic.nix
index 81e785e4ec73..1eaa442f4d71 100644
--- a/pkgs/servers/http/nginx/generic.nix
+++ b/pkgs/servers/http/nginx/generic.nix
@@ -18,6 +18,7 @@ outer@{ lib, stdenv, fetchurl, fetchpatch, openssl, zlib, pcre, libxml2, libxslt
 , nginxVersion ? version
 , src ? null # defaults to upstream nginx ${version}
 , hash ? null # when not specifying src
+, freenginx ? false
 , configureFlags ? []
 , nativeBuildInputs ? []
 , buildInputs ? []
@@ -54,10 +55,15 @@ stdenv.mkDerivation {
 
   outputs = [ "out" "doc" ];
 
-  src = if src != null then src else fetchurl {
-    url = "https://nginx.org/download/nginx-${version}.tar.gz";
-    inherit hash;
-  };
+  src =
+    let
+      domain = if freenginx then "freenginx.org" else "nginx.org";
+    in
+    if src != null then src else
+    fetchurl {
+      url = "https://${domain}/download/nginx-${version}.tar.gz";
+      inherit hash;
+    };
 
   nativeBuildInputs = [
     installShellFiles
diff --git a/pkgs/servers/http/nginx/stable-free.nix b/pkgs/servers/http/nginx/stable-free.nix
new file mode 100644
index 000000000000..045bb879e58e
--- /dev/null
+++ b/pkgs/servers/http/nginx/stable-free.nix
@@ -0,0 +1,8 @@
+{ callPackage, ... } @ args:
+
+callPackage ./generic.nix args {
+  pname = "freenginx";
+  version = "1.24.0";
+  freenginx = true;
+  hash = "sha256-d6JUFje5KmIePudndsi3tAz21wfmm6U6lAKD4w/y9V0=";
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0792f2808ad6..30b1453b6fea 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -26576,6 +26576,8 @@ with pkgs;
 
   nginx = nginxStable;
 
+  freenginx = freenginxStable;
+
   nginx-doc = callPackage ../data/documentation/nginx-doc { };
 
   nginxQuic = callPackage ../servers/http/nginx/quic.nix {
@@ -26596,6 +26598,15 @@ with pkgs;
     modules = [ nginxModules.rtmp nginxModules.dav nginxModules.moreheaders ];
   };
 
+  freenginxStable = callPackage ../servers/http/nginx/stable-free.nix {
+    zlib = zlib-ng.override { withZlibCompat = true; };
+    withPerl = false;
+    # We don't use `with` statement here on purpose!
+    # See https://github.com/NixOS/nixpkgs/pull/10474#discussion_r42369334
+    modules = [ nginxModules.rtmp nginxModules.dav nginxModules.moreheaders ];
+  };
+
+
   nginxMainline = callPackage ../servers/http/nginx/mainline.nix {
     zlib = zlib-ng.override { withZlibCompat = true; };
     withKTLS = true;
