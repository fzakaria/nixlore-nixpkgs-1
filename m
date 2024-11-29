From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ci/eval: test aliases
Date: Fri, 29 Nov 2024 21:59:04 +0000
Message-ID: <360242.patch.b47354725fb0@nixpkgs.nixlore.dev>
In-Reply-To: <360242@nixpkgs.nixlore.dev>
References: <360242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360242/commits/b47354725fb0cd2f0a2a132dce5b0e8f657e8174
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Aliases do not add new packages, so basic evaluation with nix-env should
be enough and fairly quick.
---
 .github/workflows/eval.yml | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/.github/workflows/eval.yml b/.github/workflows/eval.yml
index 280ed141576c..ed3e266d201d 100644
--- a/.github/workflows/eval.yml
+++ b/.github/workflows/eval.yml
@@ -59,6 +59,24 @@ jobs:
           name: paths
           path: result/*
 
+  eval-aliases:
+    name: Eval nixpkgs with aliases enabled
+    runs-on: ubuntu-latest
+    needs: attrs
+    steps:
+      - name: Check out the PR at the test merge commit
+        uses: actions/checkout@11bd71901bbe5b1630ceea73d27597364c9af683 # v4.2.2
+        with:
+          ref: ${{ needs.attrs.outputs.mergedSha }}
+          path: nixpkgs
+
+      - name: Install Nix
+        uses: cachix/install-nix-action@08dcb3a5e62fa31e2da3d490afc4176ef55ecd72 # v30
+
+      - name: Query nixpkgs with aliases enabled to check for basic syntax errors
+        run: |
+          time nix-env -I ./nixpkgs -f ./nixpkgs -qa '*' --option restrict-eval true --option allow-import-from-derivation false >/dev/null
+
   outpaths:
     name: Outpaths
     runs-on: ubuntu-latest
