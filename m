From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] ci/lib-tests: init
Date: Mon, 05 May 2025 20:02:27 +0000
Message-ID: <404466.patch.7097614efd0f@nixpkgs.nixlore.dev>
In-Reply-To: <404466@nixpkgs.nixlore.dev>
References: <404466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404466/commits/7097614efd0f7a2c8ddd071a759a10451e02f3a5
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows running the lib-tests locally in exactly the same way that
they are run in CI:

  nix-build ci -A lib-tests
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
index 67f59d61bfd4..d47608566d58 100644
--- a/ci/default.nix
+++ b/ci/default.nix
@@ -70,4 +70,7 @@ in
   requestReviews = pkgs.callPackage ./request-reviews { };
   codeownersValidator = pkgs.callPackage ./codeowners-validator { };
   eval = pkgs.callPackage ./eval { };
+
+  # CI jobs
+  lib-tests = import ../lib/tests/release.nix { inherit pkgs; };
 }
