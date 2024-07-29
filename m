From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/18] fetchFromSavannah: set meta.repository attribute
Date: Mon, 29 Jul 2024 02:08:18 +0000
Message-ID: <330756.patch.5b4c6f063ee3@nixpkgs.nixlore.dev>
In-Reply-To: <330756@nixpkgs.nixlore.dev>
References: <330756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330756/commits/5b4c6f063ee3479af3b399b1da3d55794a04b357
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So that it can be "inherited" by the caller.

Set it to a list so that it can be "expanded".
---
 pkgs/build-support/fetchsavannah/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/build-support/fetchsavannah/default.nix b/pkgs/build-support/fetchsavannah/default.nix
index e75e25fc1e70..66a740dd74b4 100644
--- a/pkgs/build-support/fetchsavannah/default.nix
+++ b/pkgs/build-support/fetchsavannah/default.nix
@@ -8,5 +8,6 @@ lib.makeOverridable (
   inherit name;
   url = "https://git.savannah.gnu.org/cgit/${repo}.git/snapshot/${repo}-${rev}.tar.gz";
   meta.homepage = "https://git.savannah.gnu.org/cgit/${repo}.git/";
+  meta.repository = [ "https://git.savannah.gnu.org/cgit/${repo}.git/" ];
 } // removeAttrs args [ "repo" "rev" ]) // { inherit rev; }
 )
