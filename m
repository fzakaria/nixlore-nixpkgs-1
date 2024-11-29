From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ci/check-shell: only run if `shell.nix` or `./ci/**` is changed
Date: Fri, 29 Nov 2024 22:43:32 +0000
Message-ID: <360249.patch.cb016f116bf8@nixpkgs.nixlore.dev>
In-Reply-To: <360249@nixpkgs.nixlore.dev>
References: <360249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360249/commits/cb016f116bf8134bb2095cdec67cf37eae747a04
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

saves a bit of CI time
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
 
