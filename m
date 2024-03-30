From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/18] fetchFromGitiles: set meta.repository attribute
Date: Sat, 30 Mar 2024 17:50:29 +0000
Message-ID: <300286.patch.316601d74242@nixpkgs.nixlore.dev>
In-Reply-To: <300286@nixpkgs.nixlore.dev>
References: <300286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300286/commits/316601d742427f02ac06dad9e7c236a2bacf6028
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
