From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] workflows/keep-sorted: make it fail
Date: Mon, 05 May 2025 19:54:49 +0000
Message-ID: <404463.patch.4e1b4ee420f3@nixpkgs.nixlore.dev>
In-Reply-To: <404463@nixpkgs.nixlore.dev>
References: <404463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404463/commits/4e1b4ee420f36e5e204fef11358c33bd50c4577b
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This never worked as intended, because it relies on "-o pipefail", which
is not set in GitHub Actions by default. It will be set when explicitly
selecting the shell as bash, though.

https://docs.github.com/en/actions/writing-workflows/workflow-syntax-for-github-actions#exit-codes-and-error-action-preference
(cherry picked from commit b36d85b7316a5d3b92f918a6e6f234fbed0183f0)
---
 .github/workflows/keep-sorted.yml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/.github/workflows/keep-sorted.yml b/.github/workflows/keep-sorted.yml
index b23295a23af4..8c7688ad42e3 100644
--- a/.github/workflows/keep-sorted.yml
+++ b/.github/workflows/keep-sorted.yml
@@ -36,5 +36,6 @@ jobs:
         run: "nix-env -f '<nixpkgs>' -iAP keep-sorted jq"
 
       - name: Check that Nix files are sorted
+        shell: bash
         run: |
           git ls-files | xargs keep-sorted --mode lint | jq --raw-output '.[] | "Please make sure any new entries in \(.path) are sorted alphabetically."'
