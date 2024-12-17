From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] codeowners: skip for merge queues
Date: Tue, 17 Dec 2024 09:43:29 +0000
Message-ID: <365852.patch.2297a1563db7@nixpkgs.nixlore.dev>
In-Reply-To: <365852@nixpkgs.nixlore.dev>
References: <365852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365852/commits/2297a1563db76e8fa306204bb40569cfc2566c3c
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This would just create unnecessary noise
---
 .github/workflows/codeowners-v2.yml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/.github/workflows/codeowners-v2.yml b/.github/workflows/codeowners-v2.yml
index 5cfeafa8489e..4da9e29cf060 100644
--- a/.github/workflows/codeowners-v2.yml
+++ b/.github/workflows/codeowners-v2.yml
@@ -34,6 +34,7 @@ env:
 
 jobs:
   get-merge-commit:
+    if: github.actor != 'mergify[bot]' || !startsWith(github.head_ref, 'mergify/merge-queue/')
     uses: ./.github/workflows/get-merge-commit.yml
 
   # Check that code owners is valid
