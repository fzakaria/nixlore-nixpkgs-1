From: "Zhong Jianxin" <azuwis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] workflows/codeowners-v2: only run if github.repository_owner is NixOS
Date: Mon, 13 Jan 2025 20:03:17 +0000
Message-ID: <373538.patch.3dca86b9e5aa@nixpkgs.nixlore.dev>
In-Reply-To: <373538@nixpkgs.nixlore.dev>
References: <373538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373538/commits/3dca86b9e5aa8a359c35d2144c83aae11b8ff63a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on fork:

```
throw new Error("Input required and not supplied: app-id");
```

(cherry picked from commit 973017d93397b72f47481d492c37e0001d9511ad)
---
 .github/workflows/codeowners-v2.yml | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/.github/workflows/codeowners-v2.yml b/.github/workflows/codeowners-v2.yml
index 8b5267b25c63..a7afd41589f5 100644
--- a/.github/workflows/codeowners-v2.yml
+++ b/.github/workflows/codeowners-v2.yml
@@ -35,6 +35,7 @@ env:
 
 jobs:
   get-merge-commit:
+    if: github.repository_owner == 'NixOS'
     uses: ./.github/workflows/get-merge-commit.yml
 
   # Check that code owners is valid
@@ -42,12 +43,11 @@ jobs:
     name: Check
     runs-on: ubuntu-24.04
     needs: get-merge-commit
-    if: needs.get-merge-commit.outputs.mergedSha
+    if: github.repository_owner == 'NixOS' && needs.get-merge-commit.outputs.mergedSha
     steps:
       - uses: cachix/install-nix-action@08dcb3a5e62fa31e2da3d490afc4176ef55ecd72 # v30
 
       - uses: cachix/cachix-action@ad2ddac53f961de1989924296a1f236fcfbaa4fc # v15
-        if: github.repository_owner == 'NixOS'
         with:
           # This cache is for the nixpkgs repo checks and should not be trusted or used elsewhere.
           name: nixpkgs-ci
@@ -88,6 +88,7 @@ jobs:
   request:
     name: Request
     runs-on: ubuntu-24.04
+    if: github.repository_owner == 'NixOS'
     steps:
       - uses: cachix/install-nix-action@08dcb3a5e62fa31e2da3d490afc4176ef55ecd72 # v30
 
