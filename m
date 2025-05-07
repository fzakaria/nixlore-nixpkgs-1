From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] labels: prevent labelling PRs to staging-next as backport
Date: Wed, 07 May 2025 10:43:05 +0000
Message-ID: <404887.patch.479ba557065b@nixpkgs.nixlore.dev>
In-Reply-To: <404887@nixpkgs.nixlore.dev>
References: <404887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404887/commits/479ba557065bc7dfaeaa79706886b439a53cc0b9
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b8ca313e970eb1a07c905c50c91206db5afde718)
---
 .github/labeler.yml | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/.github/labeler.yml b/.github/labeler.yml
index 46f54e3868b9..aa824402c976 100644
--- a/.github/labeler.yml
+++ b/.github/labeler.yml
@@ -5,7 +5,8 @@
   - any:
     - base-branch:
       - '^release-'
-      - '^staging-'
+      - '^staging-\d'
+      - '^staging-next-\d'
 
 # NOTE: bsd, darwin and cross-compilation labels are handled by ofborg
 "6.topic: agda":
