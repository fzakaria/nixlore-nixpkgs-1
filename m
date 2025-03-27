From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_16/66]_glycin-loaders:_1.1.6_=E2=86=92_1.2.rc?=
Date: Thu, 27 Mar 2025 16:31:30 +0000
Message-ID: <393771.patch.9b31ada71d2c@nixpkgs.nixlore.dev>
In-Reply-To: <393771@nixpkgs.nixlore.dev>
References: <393771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393771/commits/9b31ada71d2c15e952e9389ae67eb0bc002c97bc
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/glycin/-/compare/1.1.6...1.2.rc
---
 pkgs/by-name/gl/glycin-loaders/fix-glycin-paths.patch | 8 ++++----
 pkgs/by-name/gl/glycin-loaders/package.nix            | 4 ++--
 2 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/gl/glycin-loaders/fix-glycin-paths.patch b/pkgs/by-name/gl/glycin-loaders/fix-glycin-paths.patch
index f05edf96a72a..27b4b1401588 100644
--- a/pkgs/by-name/gl/glycin-loaders/fix-glycin-paths.patch
+++ b/pkgs/by-name/gl/glycin-loaders/fix-glycin-paths.patch
@@ -1,17 +1,17 @@
 diff --git a/vendor/glycin/src/sandbox.rs b/vendor/glycin/src/sandbox.rs
-index 7d00b36..aa70dc7 100644
+index 08db832..4f44b21 100644
 --- a/vendor/glycin/src/sandbox.rs
 +++ b/vendor/glycin/src/sandbox.rs
-@@ -165,7 +165,7 @@ impl Sandbox {
+@@ -202,7 +202,7 @@ impl Sandbox {
  
-                 args.push(self.command);
+                 args.push(self.exec());
  
 -                ("bwrap".into(), args, Some(seccomp_memfd))
 +                ("@bwrap@".into(), args, Some(seccomp_memfd))
              }
              SandboxMechanism::FlatpakSpawn => {
                  let memory_limit = Self::memory_limit();
-@@ -233,8 +233,8 @@ impl Sandbox {
+@@ -299,8 +299,8 @@ impl Sandbox {
                  "/",
                  // Make /usr available as read only
                  "--ro-bind",
diff --git a/pkgs/by-name/gl/glycin-loaders/package.nix b/pkgs/by-name/gl/glycin-loaders/package.nix
index 8727e5468ef7..fcdbeba4df6b 100644
--- a/pkgs/by-name/gl/glycin-loaders/package.nix
+++ b/pkgs/by-name/gl/glycin-loaders/package.nix
@@ -24,11 +24,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "glycin-loaders";
-  version = "1.1.6";
+  version = "1.2.rc";
 
   src = fetchurl {
     url = "mirror://gnome/sources/glycin/${lib.versions.majorMinor finalAttrs.version}/glycin-${finalAttrs.version}.tar.xz";
-    hash = "sha256-2EzFaBTyKEEArTQ5pDCDe7IfD5jUbg0rWGifLBlwjwQ=";
+    hash = "sha256-n9kqQEdMIJzUA75GBL1cT42jah6mXnuG0D3KPx7bxhE=";
   };
 
   patches = [
