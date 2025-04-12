From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] .github/workflows/nix-parse-v2: also check parseability with Nix 2.3
Date: Sat, 12 Apr 2025 11:46:30 +0000
Message-ID: <398122.patch.1b89848028a2@nixpkgs.nixlore.dev>
In-Reply-To: <398122@nixpkgs.nixlore.dev>
References: <398122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398122/commits/1b89848028a28754f59393f3b1d56ae43b6d6840
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

90% of eval issues affecting Nix < 2.4 (which is supported as per
lib/minver.nix) are actually already detected at parse time since they
involve use of path interpolation / path antiquotations added in Nix
2.4 (https://nix.dev/manual/nix/2.28/release-notes/rl-2.4).

This means that we can cheaply (compared to a full eval) prevent a lot
of eval issues with the minimum supported version of Nix from ever
reaching channels.
---
 .github/workflows/nix-parse-v2.yml | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/.github/workflows/nix-parse-v2.yml b/.github/workflows/nix-parse-v2.yml
index 497bba08ae97..650aee479c6f 100644
--- a/.github/workflows/nix-parse-v2.yml
+++ b/.github/workflows/nix-parse-v2.yml
@@ -10,10 +10,17 @@ jobs:
     uses: ./.github/workflows/get-merge-commit.yml
 
   tests:
-    name: nix-files-parseable-check
+    name: ${{ format('nix-files-parseable-check ({0})', matrix.nix_version.name) }}
     runs-on: ubuntu-24.04
     needs: get-merge-commit
     if: "needs.get-merge-commit.outputs.mergedSha && !contains(github.event.pull_request.title, '[skip treewide]')"
+    strategy:
+      matrix:
+        nix_version:
+          - name: "2.3.18"
+            install_url: "https://releases.nixos.org/nix/nix-2.3.18/install"
+          - name: "latest stable"
+            install_url: ""
     steps:
       - name: Get list of changed files from PR
         env:
@@ -36,6 +43,7 @@ jobs:
         with:
           extra_nix_config: sandbox = true
           nix_path: nixpkgs=channel:nixpkgs-unstable
+          install_url: ${{ matrix.nix_version.install_url }}
 
       - name: Parse all changed or added nix files
         run: |
