From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] rustPlatform.fetchCargoVendor: reduce closure size to avoid infrecs
Date: Mon, 31 Mar 2025 09:19:41 +0000
Message-ID: <394853.patch.25da1808a244@nixpkgs.nixlore.dev>
In-Reply-To: <394853@nixpkgs.nixlore.dev>
References: <394853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394853/commits/25da1808a2446698219ed0bb75a433dd188f9026
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../build-support/rust/fetch-cargo-vendor.nix | 20 ++++++++++---------
 1 file changed, 11 insertions(+), 9 deletions(-)

diff --git a/pkgs/build-support/rust/fetch-cargo-vendor.nix b/pkgs/build-support/rust/fetch-cargo-vendor.nix
index ce015b099382..934b3e9c5074 100644
--- a/pkgs/build-support/rust/fetch-cargo-vendor.nix
+++ b/pkgs/build-support/rust/fetch-cargo-vendor.nix
@@ -58,15 +58,17 @@ let
 
       impureEnvVars = lib.fetchers.proxyImpureEnvVars;
 
-      nativeBuildInputs =
-        [
-          fetchCargoVendorUtil
-          cacert
-        ]
-        ++ lib.optionals allowGitDependencies [
-          nix-prefetch-git
-        ]
-        ++ nativeBuildInputs;
+      nativeBuildInputs = [
+        fetchCargoVendorUtil
+        cacert
+        # We don't want to depend on anything that depends on fetchCargoVendor
+        (nix-prefetch-git.override {
+          # We never use the nix part of the nix-prefetch-git script
+          nixForLinking = null;
+          # We never use the git-lfs part of the nix-prefetch-git script
+          git-lfs = null;
+        })
+      ] ++ nativeBuildInputs;
 
       buildPhase = ''
         runHook preBuild
