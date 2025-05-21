From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] liburcu: enable parallel building
Date: Wed, 21 May 2025 05:52:13 +0000
Message-ID: <409294.patch.9b27c596f4a6@nixpkgs.nixlore.dev>
In-Reply-To: <409294@nixpkgs.nixlore.dev>
References: <409294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409294/commits/9b27c596f4a66d32259e8f2e2eec5a4d0fb3f615
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/liburcu/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/li/liburcu/package.nix b/pkgs/by-name/li/liburcu/package.nix
index 2defd1381990..00dd5f7ea490 100644
--- a/pkgs/by-name/li/liburcu/package.nix
+++ b/pkgs/by-name/li/liburcu/package.nix
@@ -22,6 +22,8 @@ stdenv.mkDerivation rec {
 
   nativeCheckInputs = [ perl ];
 
+  enableParallelBuilding = true;
+
   preCheck = "patchShebangs tests/unit";
   doCheck = true;
 
