From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/19] ci/check-shell: only run if `shell.nix` or `./ci/**` is changed
Date: Wed, 01 Jan 2025 09:49:53 +0000
Message-ID: <369914.patch.5191c1a687ec@nixpkgs.nixlore.dev>
In-Reply-To: <369914@nixpkgs.nixlore.dev>
References: <369914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369914/commits/5191c1a687ec79928a1e253badda2814bd75df75
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

saves a bit of CI time

(cherry picked from commit cb016f116bf8134bb2095cdec67cf37eae747a04)
---
 .github/workflows/check-shell.yml | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/.github/workflows/check-shell.yml b/.github/workflows/check-shell.yml
index 82bc43fb9294..18ec9780b56b 100644
--- a/.github/workflows/check-shell.yml
+++ b/.github/workflows/check-shell.yml
@@ -2,6 +2,9 @@ name: "Check shell"
 
 on:
   pull_request_target:
+    paths:
+      - 'shell.nix'
+      - './ci/**'
 
 permissions: {}
 
