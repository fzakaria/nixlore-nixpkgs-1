From: "annalee" <168274788+annaleeleaves@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python311Packages.astropy-healpix: relax numpy deps
Date: Mon, 06 May 2024 10:03:04 +0000
Message-ID: <309523.patch.4259684ed24d@nixpkgs.nixlore.dev>
In-Reply-To: <309523@nixpkgs.nixlore.dev>
References: <309523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309523/commits/4259684ed24ddaa8eead6018604b6e7d32df238a
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

numpy>=2.0.0rc1 required for build-system. unfortunately,
pythonRelaxDepsHook doesn't seem to prevent the check from failing so
remove version manually from pyproject.toml
---
 pkgs/development/python-modules/astropy-healpix/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/astropy-healpix/default.nix b/pkgs/development/python-modules/astropy-healpix/default.nix
index fa04d6595e8b..26be3405964c 100644
--- a/pkgs/development/python-modules/astropy-healpix/default.nix
+++ b/pkgs/development/python-modules/astropy-healpix/default.nix
@@ -23,8 +23,13 @@ buildPythonPackage rec {
     hash = "sha256-3l0qfsl7FnBFBmlx8loVDR5AYfBxWb4jZJY02zbnl0Y=";
   };
 
+  postPatch = ''
+    substituteInPlace pyproject.toml --replace "numpy>=2.0.0rc1" "numpy"
+  '';
+
   nativeBuildInputs = [
     astropy-extension-helpers
+    numpy
     setuptools
     setuptools-scm
   ];
