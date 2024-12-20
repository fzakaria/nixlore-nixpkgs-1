From: "Reno Dakota" <paparodeo@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.astropy: fix clang build
Date: Fri, 20 Dec 2024 09:47:52 +0000
Message-ID: <366757.patch.37582d601991@nixpkgs.nixlore.dev>
In-Reply-To: <366757@nixpkgs.nixlore.dev>
References: <366757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366757/commits/37582d6019911910bfc185151a4165936cf5c44d
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Parts of the build compile with -Werror and the build also passes in
-fno-strict-overflow which generates an unused command line argument
warning which causes the build to fail when -Werror is present.

Add -Wno-error=unused-command-line-argument to ignore.
---
 pkgs/development/python-modules/astropy/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/astropy/default.nix b/pkgs/development/python-modules/astropy/default.nix
index 4e26f583b2f9..ef024251b855 100644
--- a/pkgs/development/python-modules/astropy/default.nix
+++ b/pkgs/development/python-modules/astropy/default.nix
@@ -62,6 +62,10 @@ buildPythonPackage rec {
     hash = "sha256-6S18n+6G6z34cU5d1Bu/nxY9ND4aGD2Vv2vQnkMTyUA=";
   };
 
+  env = lib.optionalAttrs stdenv.cc.isClang {
+    NIX_CFLAGS_COMPILE = "-Wno-error=unused-command-line-argument";
+  };
+
   build-system = [
     cython
     extension-helpers
