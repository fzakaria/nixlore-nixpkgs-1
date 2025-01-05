From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] unbound: fix cross
Date: Sun, 05 Jan 2025 04:13:16 +0000
Message-ID: <371057.patch.71a2a78f63c8@nixpkgs.nixlore.dev>
In-Reply-To: <371057@nixpkgs.nixlore.dev>
References: <371057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371057/commits/71a2a78f63c8354cbeb1bfd4169a310d73f8aeef
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/unbound/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/un/unbound/package.nix b/pkgs/by-name/un/unbound/package.nix
index f96caa1428da..3caf97ff8c22 100644
--- a/pkgs/by-name/un/unbound/package.nix
+++ b/pkgs/by-name/un/unbound/package.nix
@@ -17,6 +17,7 @@
 , symlinkJoin
 , bison
 , nixosTests
+, buildPackages
   #
   # By default unbound will not be built with systemd support. Unbound is a very
   # common dependency. The transitive dependency closure of systemd also
@@ -75,6 +76,10 @@ stdenv.mkDerivation (finalAttrs: {
     ++ lib.optionals withDoH [ libnghttp2 ]
     ++ lib.optionals withPythonModule [ python ];
 
+  depsBuildBuild = [
+    buildPackages.bison
+  ];
+
   enableParallelBuilding = true;
 
   configureFlags = [
