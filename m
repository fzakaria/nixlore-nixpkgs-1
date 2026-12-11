From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] firejail: enable strictDeps and structuredAttrs
Date: Fri, 11 Dec 2026 20:05:40 +0000
Message-ID: <600993.patch.f7444a317aba@nixpkgs.nixlore.dev>
In-Reply-To: <600993@nixpkgs.nixlore.dev>
References: <600993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600993/commits/f7444a317aba4d33f385521b424e961285cceb48
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/firejail/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/fi/firejail/package.nix b/pkgs/by-name/fi/firejail/package.nix
index 939b5a2bfd07..266e2ef58605 100644
--- a/pkgs/by-name/fi/firejail/package.nix
+++ b/pkgs/by-name/fi/firejail/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   pkg-config,
+  bashNonInteractive,
   libapparmor,
   which,
   xdg-dbus-proxy,
@@ -20,13 +21,17 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "sha256-wxpSw5smOW4vm+Pz3zRUO4ULwkx1YrLQvoi5RiQ3GY8=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     pkg-config
+    which # Used in preConfigure
   ];
 
   buildInputs = [
+    bashNonInteractive # Shebang of lib/firejail/update_deb.sh
     libapparmor
-    which
   ];
 
   configureFlags = [
