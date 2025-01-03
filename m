From: "Perchun Pak" <git@perchun.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] .github/workflows/ofborg-pending.yml: delete (#370427)
Date: Fri, 03 Jan 2025 17:59:05 +0000
Message-ID: <370682.patch.8ab38ea7327e@nixpkgs.nixlore.dev>
In-Reply-To: <370682@nixpkgs.nixlore.dev>
References: <370682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370682/commits/8ab38ea7327e39ef74d9c5a6a60d79dabec74c21
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ofborg is dead for a few days, so this workflow is useless.

https://discourse.nixos.org/t/infrastructure-announcement-the-future-of-ofborg-your-help-needed/56025
(cherry picked from commit a748f4ce0750f1c908c2f09069a20f14429d7b4c)
---
 .github/workflows/ofborg-pending.yml | 34 ----------------------------
 1 file changed, 34 deletions(-)
 delete mode 100644 .github/workflows/ofborg-pending.yml

diff --git a/.github/workflows/ofborg-pending.yml b/.github/workflows/ofborg-pending.yml
deleted file mode 100644
index 2eba88598d7f..000000000000
--- a/.github/workflows/ofborg-pending.yml
+++ /dev/null
@@ -1,34 +0,0 @@
-name: "Set pending OfBorg status"
-on:
-  pull_request_target:
-
-# Sets the ofborg-eval status to "pending" to signal that we are waiting for
-# OfBorg even if it is running late. The status will be overwritten by OfBorg
-# once it starts evaluation.
-
-# WARNING:
-# When extending this action, be aware that $GITHUB_TOKEN allows (restricted) write access to
-# the GitHub repository. This means that it should not evaluate user input in a
-# way that allows code injection.
-
-permissions:
-  contents: read
-
-jobs:
-  action:
-    name: set-ofborg-pending
-    if: github.repository_owner == 'NixOS'
-    permissions:
-      statuses: write
-    runs-on: ubuntu-latest
-    steps:
-    - name: "Set pending OfBorg status"
-      env:
-        GITHUB_TOKEN: ${{ secrets.GITHUB_TOKEN }}
-      run: |
-        curl \
-          -X POST \
-          -H "Accept: application/vnd.github.v3+json" \
-          -H "Authorization: Bearer $GITHUB_TOKEN" \
-          -d '{"context": "ofborg-eval", "state": "pending", "description": "Waiting for OfBorg..."}' \
-          "https://api.github.com/repos/NixOS/nixpkgs/commits/${{ github.event.pull_request.head.sha }}/statuses"
