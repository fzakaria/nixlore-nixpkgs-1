From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] zvbi: enable parallel building
Date: Sat, 15 Mar 2025 09:18:43 +0000
Message-ID: <390073.patch.3cbf014f122c@nixpkgs.nixlore.dev>
In-Reply-To: <390073@nixpkgs.nixlore.dev>
References: <390073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390073/commits/3cbf014f122cd718b064f2cb5f6376edeb6406c2
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9df512b8f768492457b1d79ec760baac37d04e66)
---
 pkgs/by-name/zv/zvbi/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/zv/zvbi/package.nix b/pkgs/by-name/zv/zvbi/package.nix
index 6a175b2ff291..d7dfa3900110 100644
--- a/pkgs/by-name/zv/zvbi/package.nix
+++ b/pkgs/by-name/zv/zvbi/package.nix
@@ -37,6 +37,8 @@ stdenv.mkDerivation (finalAttrs: {
     "man"
   ];
 
+  enableParallelBuilding = true;
+
   passthru = {
     tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
     updateScript = gitUpdater { rev-prefix = "v"; };
