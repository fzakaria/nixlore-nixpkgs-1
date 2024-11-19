From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] wget: enable parallel building
Date: Tue, 19 Nov 2024 08:07:24 +0000
Message-ID: <357186.patch.9fdce08d6436@nixpkgs.nixlore.dev>
In-Reply-To: <357186@nixpkgs.nixlore.dev>
References: <357186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357186/commits/9fdce08d64363364d190ec40ef79bed8d58cb98e
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a9b6686b4faa0a0b79b408bcaa67232344abab8b)
---
 pkgs/by-name/wg/wget/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/wg/wget/package.nix b/pkgs/by-name/wg/wget/package.nix
index 956b60006fc2..6b625571dc12 100644
--- a/pkgs/by-name/wg/wget/package.nix
+++ b/pkgs/by-name/wg/wget/package.nix
@@ -35,6 +35,8 @@ stdenv.mkDerivation rec {
     "--without-included-regex"
   ];
 
+  enableParallelBuilding = true;
+
   __darwinAllowLocalNetworking = true;
   doCheck = true;
   preCheck = ''
