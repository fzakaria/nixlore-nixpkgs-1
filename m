From: "Willy" <jemand771@gmx.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.lcov-cobertura: fix build
Date: Fri, 02 May 2025 18:06:22 +0000
Message-ID: <403700.patch.2d9a30e4cbc6@nixpkgs.nixlore.dev>
In-Reply-To: <403700@nixpkgs.nixlore.dev>
References: <403700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403700/commits/2d9a30e4cbc646abd0f574ef6682ae79ff9cf921
X-GitHub-Login: jemand771
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

should really be PR'd upstream, patch for now
---
 pkgs/development/python-modules/lcov-cobertura/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/lcov-cobertura/default.nix b/pkgs/development/python-modules/lcov-cobertura/default.nix
index b9e1551744c7..07c5f4aa4325 100644
--- a/pkgs/development/python-modules/lcov-cobertura/default.nix
+++ b/pkgs/development/python-modules/lcov-cobertura/default.nix
@@ -20,6 +20,12 @@ buildPythonPackage rec {
     hash = "sha256-76jiZPK93rt/UCTkrOErYz2dWQSLxkdCfR4blojItY8=";
   };
 
+  # https://github.com/eriwen/lcov-to-cobertura-xml/issues/63
+  postPatch = ''
+    substituteInPlace setup.cfg \
+      --replace-fail 'License :: OSI Approved :: Apache Software License' ""
+  '';
+
   build-system = [
     setuptools
     setuptools-scm
