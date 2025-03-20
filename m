From: "Jared Baur" <jaredbaur@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] lief: build shared library when stdenv is not static
Date: Thu, 20 Mar 2025 05:34:21 +0000
Message-ID: <391478.patch.f341b4c39654@nixpkgs.nixlore.dev>
In-Reply-To: <391478@nixpkgs.nixlore.dev>
References: <391478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391478/commits/f341b4c39654deeb699e0a5fe933921d701f0f82
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This makes the libLIEF library consistent with the package-set it is
obtained from (i.e. `libLIEF.a` for `pkgs.pkgsStatic` and `libLIEF.so`
for `pkgs`).
---
 pkgs/development/libraries/lief/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/lief/default.nix b/pkgs/development/libraries/lief/default.nix
index edfab6d8d132..da7ea8898fc7 100644
--- a/pkgs/development/libraries/lief/default.nix
+++ b/pkgs/development/libraries/lief/default.nix
@@ -47,6 +47,8 @@ stdenv.mkDerivation (finalAttrs: {
     scikit-build-core
   ];
 
+  cmakeFlags = [ (lib.cmakeBool "BUILD_SHARED_LIBS" (!stdenv.hostPlatform.isStatic)) ];
+
   postBuild = ''
     pushd ../api/python
     ${pyEnv.interpreter} -m build --no-isolation --wheel --skip-dependency-check --config-setting=--parallel=$NIX_BUILD_CORES
