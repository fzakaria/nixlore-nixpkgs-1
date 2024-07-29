From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/18] fetchFromGitiles: set meta.repository attribute
Date: Mon, 29 Jul 2024 02:08:16 +0000
Message-ID: <330756.patch.67d1098e602e@nixpkgs.nixlore.dev>
In-Reply-To: <330756@nixpkgs.nixlore.dev>
References: <330756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330756/commits/67d1098e602efdea243553bbea97211c9d3e48d3
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So that it can be "inherited" by the caller.

Set it to a list so that it can be "expanded".
---
 pkgs/build-support/fetchgitiles/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/build-support/fetchgitiles/default.nix b/pkgs/build-support/fetchgitiles/default.nix
index be81c6e8a4c2..4e4e34ac3886 100644
--- a/pkgs/build-support/fetchgitiles/default.nix
+++ b/pkgs/build-support/fetchgitiles/default.nix
@@ -8,5 +8,6 @@ fetchzip ({
   url = "${url}/+archive/${rev}.tar.gz";
   stripRoot = false;
   meta.homepage = url;
+  meta.repository = [ url ];
 } // removeAttrs args [ "url" "rev" ]) // { inherit rev; }
 )
