From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] labels: fix backport labels for CI workflows
Date: Mon, 05 May 2025 15:10:34 +0000
Message-ID: <404395.patch.54331e110177@nixpkgs.nixlore.dev>
In-Reply-To: <404395@nixpkgs.nixlore.dev>
References: <404395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404395/commits/54331e1101775c0e8c0cdc642016ec1a79935cbb
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke in #402304.

According to the upstream docs it's possible to use the same label
multiple times, this should work.
---
 .github/labeler-no-sync.yml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/.github/labeler-no-sync.yml b/.github/labeler-no-sync.yml
index 013156bf26a3..0ae69549d6dc 100644
--- a/.github/labeler-no-sync.yml
+++ b/.github/labeler-no-sync.yml
@@ -28,6 +28,8 @@
       - any-glob-to-any-file:
         - .github/workflows/*
         - ci/**/*.*
+
+"backport release-24.11":
   - all:
     - head-branch:
       # r-ryantm's branches have this prefix.
