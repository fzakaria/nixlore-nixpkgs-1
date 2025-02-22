From: "Zhong Jianxin" <azuwis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] workflows/eval: Only request maintainer reviews if github.repository_owner is NixOS
Date: Sat, 22 Feb 2025 13:31:53 +0000
Message-ID: <384244.patch.acd6cfb7660d@nixpkgs.nixlore.dev>
In-Reply-To: <384244@nixpkgs.nixlore.dev>
References: <384244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384244/commits/acd6cfb7660d0a6f842e2dc3d3dd88bd810cc4ab
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Prevent failure on fork:

```
throw new Error("Input required and not supplied: app-id");
```
---
 .github/workflows/eval.yml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/.github/workflows/eval.yml b/.github/workflows/eval.yml
index beb993655af9..0591ff28ec36 100644
--- a/.github/workflows/eval.yml
+++ b/.github/workflows/eval.yml
@@ -243,6 +243,7 @@ jobs:
       # Can't use the token received from permissions above, because it can't get enough permissions
       - uses: actions/create-github-app-token@0d564482f06ca65fa9e77e2510873638c82206f2 # v1.11.5
         id: app-token
+        if: github.repository_owner == 'NixOS'
         with:
           app-id: ${{ vars.OWNER_APP_ID }}
           private-key: ${{ secrets.OWNER_APP_PRIVATE_KEY }}
@@ -323,6 +324,7 @@ jobs:
           NUMBER: ${{ github.event.number }}
 
       - name: Requesting maintainer reviews
+        if: github.repository_owner == 'NixOS'
         run: |
           # maintainers.json contains GitHub IDs. Look up handles to request reviews from.
           # There appears to be no API to request reviews based on GitHub IDs
