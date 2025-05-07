From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] labels: prevent labelling PRs to staging-next as backport
Date: Wed, 07 May 2025 10:25:56 +0000
Message-ID: <404883.patch.b8ca313e970e@nixpkgs.nixlore.dev>
In-Reply-To: <404883@nixpkgs.nixlore.dev>
References: <404883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404883/commits/b8ca313e970eb1a07c905c50c91206db5afde718
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/labeler.yml | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/.github/labeler.yml b/.github/labeler.yml
index ef7483d6e20b..03d218711774 100644
--- a/.github/labeler.yml
+++ b/.github/labeler.yml
@@ -7,7 +7,8 @@
   - any:
     - base-branch:
       - '^release-'
-      - '^staging-'
+      - '^staging-\d'
+      - '^staging-next-\d'
 
 # NOTE: bsd, darwin and cross-compilation labels are handled by ofborg
 "6.topic: agda":
