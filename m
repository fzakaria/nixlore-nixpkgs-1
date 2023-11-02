From: "linsui" <linsui555@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fetchgit: export http_proxy instead of config it locally
Date: Thu, 02 Nov 2023 09:42:44 +0000
Message-ID: <264983.patch.7bf8d486cdac@nixpkgs.nixlore.dev>
In-Reply-To: <264983@nixpkgs.nixlore.dev>
References: <264983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264983/commits/7bf8d486cdacca7399a3bcaaee67f5fac64c913f
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So that it works for submodules
---
 pkgs/build-support/fetchgit/nix-prefetch-git | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/build-support/fetchgit/nix-prefetch-git b/pkgs/build-support/fetchgit/nix-prefetch-git
index feb6c9e30535..ffb65b8e336e 100755
--- a/pkgs/build-support/fetchgit/nix-prefetch-git
+++ b/pkgs/build-support/fetchgit/nix-prefetch-git
@@ -15,7 +15,7 @@ branchName=$NIX_PREFETCH_GIT_BRANCH_NAME
 
 # ENV params
 out=${out:-}
-http_proxy=${http_proxy:-}
+export http_proxy=${http_proxy:-}
 
 # allow overwriting cacert's ca-bundle.crt with a custom one
 # this can be done by setting NIX_GIT_SSL_CAINFO and NIX_SSL_CERT_FILE environment variables for the nix-daemon
@@ -120,7 +120,6 @@ init_remote(){
         git config remote.origin.partialclonefilter "blob:none"
         echo "$sparseCheckout" | git sparse-checkout set --stdin ${nonConeMode:+--no-cone}
     fi
-    ( [ -n "$http_proxy" ] && clean_git config http.proxy "$http_proxy" ) || true
 }
 
 # Return the reference of an hash if it exists on the remote repository.
