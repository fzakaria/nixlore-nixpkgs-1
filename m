From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/18] fetchFromRepoOrCz: set meta.repository attribute
Date: Mon, 29 Jul 2024 02:08:17 +0000
Message-ID: <330756.patch.08115b6f6ee5@nixpkgs.nixlore.dev>
In-Reply-To: <330756@nixpkgs.nixlore.dev>
References: <330756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330756/commits/08115b6f6ee56aef330ac1adf3a9efb6b5aec277
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So that it can be "inherited" by the caller.

Set it to a list so that it can be "expanded".
---
 pkgs/build-support/fetchrepoorcz/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/build-support/fetchrepoorcz/default.nix b/pkgs/build-support/fetchrepoorcz/default.nix
index 3ac7cace0dcf..ecb851cf05d4 100644
--- a/pkgs/build-support/fetchrepoorcz/default.nix
+++ b/pkgs/build-support/fetchrepoorcz/default.nix
@@ -7,4 +7,5 @@
   inherit name;
   url = "https://repo.or.cz/${repo}.git/snapshot/${rev}.tar.gz";
   meta.homepage = "https://repo.or.cz/${repo}.git/";
+  meta.repository = [ "https://repo.or.cz/${repo}.git/" ];
 } // removeAttrs args [ "repo" "rev" ]) // { inherit rev; }
