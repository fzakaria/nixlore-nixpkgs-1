From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] wget: enable parallel building
Date: Tue, 19 Nov 2024 09:06:45 +0000
Message-ID: <357202.patch.b04fac768ea1@nixpkgs.nixlore.dev>
In-Reply-To: <357202@nixpkgs.nixlore.dev>
References: <357202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357202/commits/b04fac768ea110d6837008bec131fcd7b98b6f70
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
