From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/15] workflows/check-shell: test aarch64-linux and x86_64-darwin as well
Date: Sun, 11 May 2025 10:28:51 +0000
Message-ID: <406136.patch.02cfad902317@nixpkgs.nixlore.dev>
In-Reply-To: <406136@nixpkgs.nixlore.dev>
References: <406136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406136/commits/02cfad902317edf7bad4897c99fd3bef9fbc59df
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GitHub has all the different runners, so we can just as well check that
shell.nix works.

(cherry picked from commit a56fa7a4a2e5980c32db9ee92f87c845458f2b97)
---
 .github/workflows/check-shell.yml | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/.github/workflows/check-shell.yml b/.github/workflows/check-shell.yml
index 3e8df619dbd1..c8ecf553f107 100644
--- a/.github/workflows/check-shell.yml
+++ b/.github/workflows/check-shell.yml
@@ -16,6 +16,10 @@ jobs:
         include:
           - runner: ubuntu-24.04
             system: x86_64-linux
+          - runner: ubuntu-24.04-arm
+            system: aarch64-linux
+          - runner: macos-13
+            system: x86_64-darwin
           - runner: macos-14
             system: aarch64-darwin
 
