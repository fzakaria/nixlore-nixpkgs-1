From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] workflows/codeowners-v2: only request if PR is still opened
Date: Sat, 03 May 2025 14:53:29 +0000
Message-ID: <403930.patch.f94c2bdd6e9e@nixpkgs.nixlore.dev>
In-Reply-To: <403930@nixpkgs.nixlore.dev>
References: <403930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403930/commits/f94c2bdd6e9ec531db4a44945d3ab43a7c3cee28
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This workflow might currently be triggered even after the author closes
the PR. This creates unnecessary noise, and if the author has deleted
the branch, it results in a
"fatal: couldn't find remote ref $BRANCH_NAME" error.
---
 .github/workflows/codeowners-v2.yml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/.github/workflows/codeowners-v2.yml b/.github/workflows/codeowners-v2.yml
index 831a58fdd74a..72ea235498ff 100644
--- a/.github/workflows/codeowners-v2.yml
+++ b/.github/workflows/codeowners-v2.yml
@@ -90,7 +90,7 @@ jobs:
   request:
     name: Request
     runs-on: ubuntu-24.04
-    if: github.repository_owner == 'NixOS'
+    if: github.repository_owner == 'NixOS' && github.event.pull_request.state == 'open'
     steps:
       - uses: cachix/install-nix-action@754537aaedb35f72ab11a60cc162c49ef3016495 # v31
 
