From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] labels: automatically add labels for 24.11 on CI PRs
Date: Mon, 02 Jun 2025 16:05:39 +0000
Message-ID: <413280.patch.252659081e25@nixpkgs.nixlore.dev>
In-Reply-To: <413280@nixpkgs.nixlore.dev>
References: <413280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413280/commits/252659081e250858a40bd96b27d0f13b6cce136f
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The chained backport unstable -> 25.05 -> 24.11 became too annoying for
me.
---
 .github/labeler-no-sync.yml | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/.github/labeler-no-sync.yml b/.github/labeler-no-sync.yml
index 2d4836c58b7b..7464dfd71bb6 100644
--- a/.github/labeler-no-sync.yml
+++ b/.github/labeler-no-sync.yml
@@ -22,6 +22,13 @@
         - doc/**/*
         - nixos/doc/**/*
 
+"backport release-24.11":
+  - any:
+    - changed-files:
+      - any-glob-to-any-file:
+        - .github/workflows/*
+        - ci/**/*.*
+
 "backport release-25.05":
   - any:
     - changed-files:
