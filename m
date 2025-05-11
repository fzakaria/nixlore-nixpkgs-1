From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/15] ci/lib-tests: init
Date: Sun, 11 May 2025 10:28:40 +0000
Message-ID: <406136.patch.e3e835ca674e@nixpkgs.nixlore.dev>
In-Reply-To: <406136@nixpkgs.nixlore.dev>
References: <406136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406136/commits/e3e835ca674efb813b521d84bcc731e3755d9ba6
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows running the lib-tests locally in exactly the same way that
they are run in CI:

  nix-build ci -A lib-tests

(cherry picked from commit 7097614efd0f7a2c8ddd071a759a10451e02f3a5)
---
 .github/workflows/lib-tests.yml | 2 +-
 ci/default.nix                  | 3 +++
 2 files changed, 4 insertions(+), 1 deletion(-)

diff --git a/.github/workflows/lib-tests.yml b/.github/workflows/lib-tests.yml
index 722371ac19a2..0643f980381b 100644
--- a/.github/workflows/lib-tests.yml
+++ b/.github/workflows/lib-tests.yml
@@ -28,4 +28,4 @@ jobs:
 
       - name: Building Nixpkgs lib-tests
         run: |
-          nix-build --arg pkgs "(import ./ci/. {}).pkgs" ./lib/tests/release.nix
+          nix-build ci -A lib-tests
diff --git a/ci/default.nix b/ci/default.nix
index 9d0fff7d119a..ae1522fdac68 100644
--- a/ci/default.nix
+++ b/ci/default.nix
@@ -79,4 +79,7 @@ in
   requestReviews = pkgs.callPackage ./request-reviews { };
   codeownersValidator = pkgs.callPackage ./codeowners-validator { };
   eval = pkgs.callPackage ./eval { };
+
+  # CI jobs
+  lib-tests = import ../lib/tests/release.nix { inherit pkgs; };
 }
