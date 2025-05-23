From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] paraview: require big-parallel system feature
Date: Fri, 23 May 2025 22:19:07 +0000
Message-ID: <410330.patch.0f6fc059fc91@nixpkgs.nixlore.dev>
In-Reply-To: <410330@nixpkgs.nixlore.dev>
References: <410330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410330/commits/0f6fc059fc9168379365a4931475442a0280ec73
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3ec885597da6963a7c7aaf29195b7c9780e497d8)
---
 pkgs/applications/graphics/paraview/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/applications/graphics/paraview/default.nix b/pkgs/applications/graphics/paraview/default.nix
index d62b20303b21..6a04470707d6 100644
--- a/pkgs/applications/graphics/paraview/default.nix
+++ b/pkgs/applications/graphics/paraview/default.nix
@@ -123,6 +123,9 @@ stdenv.mkDerivation rec {
     ))
   ];
 
+  # 23k objects, >4h on a normal build slot
+  requiredSystemFeatures = [ "big-parallel" ];
+
   meta = {
     homepage = "https://www.paraview.org";
     description = "3D Data analysis and visualization application";
