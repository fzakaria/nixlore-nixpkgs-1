From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] add github action to build packages
Date: Wed, 20 Nov 2024 22:28:50 +0000
Message-ID: <357690.patch.e409bfa8e0f4@nixpkgs.nixlore.dev>
In-Reply-To: <357690@nixpkgs.nixlore.dev>
References: <357690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357690/commits/e409bfa8e0f454eb9777da02657fc5775c7f92df
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/workflows/build.yml | 83 +++++++++++++++++++++++++++++++++++++
 1 file changed, 83 insertions(+)
 create mode 100644 .github/workflows/build.yml

diff --git a/.github/workflows/build.yml b/.github/workflows/build.yml
new file mode 100644
index 000000000000..ab4b280f4e1d
--- /dev/null
+++ b/.github/workflows/build.yml
@@ -0,0 +1,83 @@
+name: "Build packages"
+on:
+  workflow_dispatch:
+    inputs:
+      packages:
+        description: "Comma-separated attributes to build"
+        type: string
+permissions:
+  issues: write
+jobs:
+  test:
+    strategy:
+      fail-fast: false
+      matrix:
+        os:
+          - ubuntu-latest
+          - macos-latest
+    runs-on: ${{ matrix.os }}
+    steps:
+      - name: Check out the PR at the test merge commit
+        uses: actions/checkout@11bd71901bbe5b1630ceea73d27597364c9af683 # v4.2.2
+      - name: Install Nix
+        uses: cachix/install-nix-action@08dcb3a5e62fa31e2da3d490afc4176ef55ecd72 # v30
+      - uses: DeterminateSystems/magic-nix-cache-action@v8
+      - name: Build package
+        run: |
+           nix build -L --impure --expr '{ packages }:
+             let
+               pkgs = import ./. {
+                 config = {
+                   allowUnfree = true;
+                   allowInsecurePredicate = x: true;
+                   allowAliases = false;
+                 };
+               };
+               lib = pkgs.lib;
+               packageList = lib.strings.splitString "," packages;
+               packageAttrs = map (package: lib.splitString "." package) packageList;
+               pkgsAndTests = map (packageAttr:
+                 let
+                   pkg = lib.attrByPath packageAttr null pkgs;
+                   tests = lib.attrByPath (packageAttr ++ ["tests"]) null pkgs;
+                   evalResult = builtins.tryEval "${pkg}";
+                 in if evalResult.success then [ pkg tests ] else []
+               ) packageAttrs;
+             in pkgsAndTests' --argstr packages '${{ inputs.packages }}'
+
+      - name: Post build status comment if part of a pull request
+        uses: actions/github-script@4020e461acd7a80762cdfff123a1fde368246fa4
+        if: always()
+        with:
+          github-token: ${{ secrets.PAT_FOR_COMMENTS }}
+          script: |
+            console.log(context);
+            console.log(context.payload.repository.owner);
+            const branch = context.payload.ref.replace('refs/heads/', '');
+            const owner = context.payload.repository.owner.login;
+            const repo = context.payload.repository.name;
+            const data = {
+              owner: "NixOS",
+              repo: "nixpkgs",
+              head: `${context.payload.repository.owner.login}:${branch}`
+            };
+            console.log(data);
+            const { data: pulls } = await github.rest.pulls.list(data);
+            console.log(pulls);
+            const pr = pulls.length > 0 ? pulls[0] : null;
+            if (pr) {
+              const status = context.conclusion;
+              const run_id = context.runId;
+              const build_url = `https://github.com/${owner}/${repo}/actions/runs/${run_id}`;
+              const packages = context.payload.inputs.packages;
+              const os = "${{ matrix.os }}";
+              const comment = `Build status: ${status}\nOS: ${os}\nPackages: ${packages}\n[Build logs](${build_url})`;
+              const issue_number = pr.number;
+              const res = await github.rest.issues.createComment({
+                owner: "NixOS",
+                repo: "nixpkgs",
+                issue_number: issue_number,
+                body: comment
+              });
+              console.log(res);
+            }
