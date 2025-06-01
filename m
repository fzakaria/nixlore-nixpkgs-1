From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] workflows/backport: improve testability in forks
Date: Sun, 01 Jun 2025 10:06:33 +0000
Message-ID: <412898.patch.ea4fd8859a2d@nixpkgs.nixlore.dev>
In-Reply-To: <412898@nixpkgs.nixlore.dev>
References: <412898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412898/commits/ea4fd8859a2df84312a347634d5f05862d780fc7
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Granting the "issues: write" permission allows creating the "port to
stable" label, if it doesn't exist, yet. This avoids failing the
workflow when testing in a fork without that label.

(cherry picked from commit e8906ae26c18e0ecb7c7969834adebf282e058a4)
---
 .github/workflows/backport.yml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/.github/workflows/backport.yml b/.github/workflows/backport.yml
index 840382d99726..69d6d701aa73 100644
--- a/.github/workflows/backport.yml
+++ b/.github/workflows/backport.yml
@@ -11,6 +11,7 @@ on:
 
 permissions:
   contents: read
+  issues: write
   pull-requests: write
 
 jobs:
