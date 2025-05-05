From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] ci/shell: init
Date: Mon, 05 May 2025 20:02:30 +0000
Message-ID: <404466.patch.7c16d15d7f18@nixpkgs.nixlore.dev>
In-Reply-To: <404466@nixpkgs.nixlore.dev>
References: <404466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404466/commits/7c16d15d7f188672c1a371dc17de08289e741089
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The dev shell can now be built locally the same way as in CI with:

  nix-build ci -A shell
---
 .github/workflows/check-shell.yml | 2 +-
 ci/default.nix                    | 1 +
 2 files changed, 2 insertions(+), 1 deletion(-)

diff --git a/.github/workflows/check-shell.yml b/.github/workflows/check-shell.yml
index d148563c4311..3e8df619dbd1 100644
--- a/.github/workflows/check-shell.yml
+++ b/.github/workflows/check-shell.yml
@@ -30,4 +30,4 @@ jobs:
       - uses: cachix/install-nix-action@526118121621777ccd86f79b04685a9319637641 # v31
 
       - name: Build shell
-        run: nix-build shell.nix
+        run: nix-build ci -A shell
diff --git a/ci/default.nix b/ci/default.nix
index 328194b506d3..396fb172df23 100644
--- a/ci/default.nix
+++ b/ci/default.nix
@@ -76,4 +76,5 @@ in
   manual-nixos = (import ../nixos/release.nix { }).manual.${system} or null;
   manual-nixpkgs = (import ../pkgs/top-level/release.nix { }).manual;
   manual-nixpkgs-tests = (import ../pkgs/top-level/release.nix { }).manual.tests;
+  shell = import ../shell.nix { inherit nixpkgs system; };
 }
