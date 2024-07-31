From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/14] osqp: fix cmake export
Date: Wed, 31 Jul 2024 17:47:53 +0000
Message-ID: <331343.patch.af6c05456c40@nixpkgs.nixlore.dev>
In-Reply-To: <331343@nixpkgs.nixlore.dev>
References: <331343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331343/commits/af6c05456c406430736eb4de5dd8c4aaac9f5c82
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ref. https://github.com/osqp/osqp/pull/481
closes https://github.com/NixOS/nixpkgs/pull/235850
---
 pkgs/development/libraries/science/math/osqp/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/libraries/science/math/osqp/default.nix b/pkgs/development/libraries/science/math/osqp/default.nix
index bcb103168466..55f00d01636a 100644
--- a/pkgs/development/libraries/science/math/osqp/default.nix
+++ b/pkgs/development/libraries/science/math/osqp/default.nix
@@ -15,6 +15,14 @@ stdenv.mkDerivation rec {
     fetchSubmodules = true;
   };
 
+  # ref https://github.com/osqp/osqp/pull/481
+  # but this patch does not apply directly on v0.6.3
+  postPatch = ''
+    substituteInPlace CMakeLists.txt --replace-fail \
+      "$<INSTALL_PREFIX>/\''${CMAKE_INSTALL_INCLUDEDIR}" \
+      "\''${CMAKE_INSTALL_FULL_INCLUDEDIR}"
+  '';
+
   nativeBuildInputs = [ cmake ];
 
   meta = with lib; {
