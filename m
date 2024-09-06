From: "Alex" <kiwi-uncurled-salt@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fetchgit: now accepts nativeBuildInputs, similar to e.g. fetchzip, fetchpatch
Date: Fri, 06 Sep 2024 05:46:38 +0000
Message-ID: <339989.patch.1f05c38ab8b2@nixpkgs.nixlore.dev>
In-Reply-To: <339989@nixpkgs.nixlore.dev>
References: <339989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339989/commits/1f05c38ab8b237f98bd2efba3fd3a0c90b5b4e28
X-GitHub-Login: 223740
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchgit/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/fetchgit/default.nix b/pkgs/build-support/fetchgit/default.nix
index fd267fe34de8..58db9549047b 100644
--- a/pkgs/build-support/fetchgit/default.nix
+++ b/pkgs/build-support/fetchgit/default.nix
@@ -23,6 +23,7 @@ lib.makeOverridable (lib.fetchers.withNormalizedHash { } (
 , sparseCheckout ? []
 , nonConeMode ? false
 , name ? null
+, nativeBuildInputs ? []
 , # Shell code executed after the file has been fetched
   # successfully. This can do things like check or transform the file.
   postFetch ? ""
@@ -90,7 +91,8 @@ stdenvNoCC.mkDerivation {
   fetcher = ./nix-prefetch-git;
 
   nativeBuildInputs = [ git cacert ]
-    ++ lib.optionals fetchLFS [ git-lfs ];
+    ++ lib.optionals fetchLFS [ git-lfs ]
+    ++ nativeBuildInputs;
 
   inherit outputHash outputHashAlgo;
   outputHashMode = "recursive";
