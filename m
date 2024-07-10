From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fetchFromBitBucket: deprecate sha256 attribute
Date: Wed, 10 Jul 2024 05:31:38 +0000
Message-ID: <326028.patch.f05b3a86a349@nixpkgs.nixlore.dev>
In-Reply-To: <326028@nixpkgs.nixlore.dev>
References: <326028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326028/commits/f05b3a86a3493700d5b636f7cc91d12e3a12877a
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchbitbucket/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/fetchbitbucket/default.nix b/pkgs/build-support/fetchbitbucket/default.nix
index 2f9103f2bb3e..17aef011d490 100644
--- a/pkgs/build-support/fetchbitbucket/default.nix
+++ b/pkgs/build-support/fetchbitbucket/default.nix
@@ -2,10 +2,11 @@
 
 lib.makeOverridable (
 { owner, repo, rev, name ? "source"
-, ... # For hash agility
+, sha256, ... # For hash agility
 }@args: fetchzip ({
   inherit name;
   url = "https://bitbucket.org/${owner}/${repo}/get/${rev}.tar.gz";
   meta.homepage = "https://bitbucket.org/${owner}/${repo}/";
+  sha256 = lib.warn "sha256 attribute is deprecated in fetchFromBitBucket. Please use hash attribute instead" sha256;
 } // removeAttrs args [ "owner" "repo" "rev" ]) // { inherit rev; }
 )
