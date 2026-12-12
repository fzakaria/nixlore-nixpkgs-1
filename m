From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.pyvex: unpin scikit-build-core
Date: Sat, 12 Dec 2026 18:44:43 +0000
Message-ID: <601466.patch.3c76ba4d5f86@nixpkgs.nixlore.dev>
In-Reply-To: <601466@nixpkgs.nixlore.dev>
References: <601466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601466/commits/3c76ba4d5f866dfd13885414186147c2f93374d3
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212184443.tG41BpNQNjCyOBtWX4TDrzbZ2d3h0GqziuxFZyB6Jtk@z>

(cherry picked from commit cc4df418c4ba56790373227f7fd2c3c08883b6ce)
---
 pkgs/development/python-modules/pyvex/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pyvex/default.nix b/pkgs/development/python-modules/pyvex/default.nix
index bcb92bdf1c57..cb18a98c3987 100644
--- a/pkgs/development/python-modules/pyvex/default.nix
+++ b/pkgs/development/python-modules/pyvex/default.nix
@@ -49,7 +49,11 @@ buildPythonPackage (finalAttrs: {
 
   dontUseCmakeConfigure = true;
 
-  postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail 'scikit-build-core ~= 1.0.2' scikit-build-core
+  ''
+  + lib.optionalString stdenv.hostPlatform.isDarwin ''
     substituteInPlace vex/Makefile-gcc \
       --replace-fail '/usr/bin/ar' 'ar'
   '';
