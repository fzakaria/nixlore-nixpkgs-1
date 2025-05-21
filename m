From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] paraview: require big-parallel system feature
Date: Wed, 21 May 2025 01:57:21 +0000
Message-ID: <409257.patch.3ec885597da6@nixpkgs.nixlore.dev>
In-Reply-To: <409257@nixpkgs.nixlore.dev>
References: <409257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409257/commits/3ec885597da6963a7c7aaf29195b7c9780e497d8
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
