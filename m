From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] workflows/manual-nixos: run on stable branches
Date: Sun, 01 Jun 2025 10:22:45 +0000
Message-ID: <412900.patch.9e369a9f3fd8@nixpkgs.nixlore.dev>
In-Reply-To: <412900@nixpkgs.nixlore.dev>
References: <412900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412900/commits/9e369a9f3fd886ea9ee9e201504d8d10fce50b62
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is no reason not to build the NixOS manual on stable branches as
well.

Also removing the restricted-eval, because it turned out not to be
necessary for the nixpkgs-manual either.

(cherry picked from commit 7f6370832b71f8299eac3279f610ed03a961ba1e)
---
 .github/workflows/manual-nixos-v2.yml | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/.github/workflows/manual-nixos-v2.yml b/.github/workflows/manual-nixos-v2.yml
index 653a5a92fbfd..640cb605433c 100644
--- a/.github/workflows/manual-nixos-v2.yml
+++ b/.github/workflows/manual-nixos-v2.yml
@@ -7,6 +7,7 @@ on:
   pull_request_target:
     branches:
       - master
+      - release-*
     paths:
       - "nixos/**"
       # Also build when the nixpkgs doc changed, since we take things like
@@ -52,7 +53,7 @@ jobs:
 
       - name: Build NixOS manual
         id: build-manual
-        run: NIX_PATH=nixpkgs=$(pwd)/untrusted nix-build --option restrict-eval true untrusted/ci -A manual-nixos --argstr system ${{ matrix.system }}
+        run: nix-build untrusted/ci -A manual-nixos --argstr system ${{ matrix.system }}
 
       - name: Upload NixOS manual
         uses: actions/upload-artifact@ea165f8d65b6e75b540449e92b4886f43607fa02 # v4.6.2
