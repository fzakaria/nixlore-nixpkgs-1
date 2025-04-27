From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libapparmor: fix static
Date: Sun, 27 Apr 2025 19:06:06 +0000
Message-ID: <402344.patch.f4949baf8c71@nixpkgs.nixlore.dev>
In-Reply-To: <402344@nixpkgs.nixlore.dev>
References: <402344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402344/commits/f4949baf8c7175bfb9ffb77fa130c61561da6312
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Python bindings were recently enabled when cross compiling, but it
still doesn't make sense to build them (a shared library) in
pkgsStatic.

Fixes: eba90bba6633 ("apparmor: 4.0.3 -> 4.1.0, rewrite")
---
 pkgs/by-name/li/libapparmor/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libapparmor/package.nix b/pkgs/by-name/li/libapparmor/package.nix
index d9d27fdd6b79..99aa886a8eaa 100644
--- a/pkgs/by-name/li/libapparmor/package.nix
+++ b/pkgs/by-name/li/libapparmor/package.nix
@@ -11,7 +11,8 @@
   withPerl ?
     stdenv.hostPlatform == stdenv.buildPlatform && lib.meta.availableOn stdenv.hostPlatform perl,
   perl,
-  withPython ? lib.meta.availableOn stdenv.hostPlatform python3Packages.python,
+  withPython ?
+    !stdenv.hostPlatform.isStatic && lib.meta.availableOn stdenv.hostPlatform python3Packages.python,
   python3Packages,
   swig,
   ncurses,
