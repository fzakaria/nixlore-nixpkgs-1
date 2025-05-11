From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/15] ci/shell: init
Date: Sun, 11 May 2025 10:28:43 +0000
Message-ID: <406136.patch.9fff4fed2acf@nixpkgs.nixlore.dev>
In-Reply-To: <406136@nixpkgs.nixlore.dev>
References: <406136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406136/commits/9fff4fed2acfc8b74744299dcb8844d424dae66b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The dev shell can now be built locally the same way as in CI with:

  nix-build ci -A shell

(cherry picked from commit 7c16d15d7f188672c1a371dc17de08289e741089)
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
index 90c35e36a33a..472764d58b09 100644
--- a/ci/default.nix
+++ b/ci/default.nix
@@ -85,4 +85,5 @@ in
   manual-nixos = (import ../nixos/release.nix { }).manual.${system} or null;
   manual-nixpkgs = (import ../pkgs/top-level/release.nix { }).manual;
   manual-nixpkgs-tests = (import ../pkgs/top-level/release.nix { }).manual.tests;
+  shell = import ../shell.nix { inherit nixpkgs system; };
 }
