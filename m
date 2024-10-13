From: "Thundertheidiot" <58880811+Thundertheidiot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fix fetchFromSavannah
Date: Sun, 13 Oct 2024 18:45:13 +0000
Message-ID: <348328.patch.b3fa8747e161@nixpkgs.nixlore.dev>
In-Reply-To: <348328@nixpkgs.nixlore.dev>
References: <348328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348328/commits/b3fa8747e161ef3c62b0936913318d5ecf9ae618
X-GitHub-Login: thundertheidiot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GNU Savannah broke/changed their snapshot api, this should work again
---
 pkgs/build-support/fetchsavannah/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/fetchsavannah/default.nix b/pkgs/build-support/fetchsavannah/default.nix
index e75e25fc1e70..c7e0897b82b3 100644
--- a/pkgs/build-support/fetchsavannah/default.nix
+++ b/pkgs/build-support/fetchsavannah/default.nix
@@ -6,7 +6,8 @@ lib.makeOverridable (
 , ... # For hash agility
 }@args: fetchzip ({
   inherit name;
-  url = "https://git.savannah.gnu.org/cgit/${repo}.git/snapshot/${repo}-${rev}.tar.gz";
+  url = "https://git.savannah.gnu.org/gitweb/?p=${repo}.git;a=snapshot;h=${rev};sf=tgz";
+  extension = "tar.gz";
   meta.homepage = "https://git.savannah.gnu.org/cgit/${repo}.git/";
 } // removeAttrs args [ "repo" "rev" ]) // { inherit rev; }
 )
