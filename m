From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/14] python312Packages.scipy: add numpy to build-system for f2py executable
Date: Fri, 30 Aug 2024 06:40:49 +0000
Message-ID: <338334.patch.a82d04144426@nixpkgs.nixlore.dev>
In-Reply-To: <338334@nixpkgs.nixlore.dev>
References: <338334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338334/commits/a82d04144426e447e87c2e38ef3c61a42b46b4bd
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is needed since pythran is not propagating numpy anymore.
---
 pkgs/development/python-modules/scipy/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/scipy/default.nix b/pkgs/development/python-modules/scipy/default.nix
index 5084f741c838..68661f70e2c4 100644
--- a/pkgs/development/python-modules/scipy/default.nix
+++ b/pkgs/development/python-modules/scipy/default.nix
@@ -109,6 +109,8 @@ buildPythonPackage {
       meson-python
       nukeReferences
       pythran
+      # For the f2py executable
+      numpy
       pkg-config
       setuptools
     ]
