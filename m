From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] workflows/labels: run to completion on error
Date: Mon, 16 Jun 2025 12:24:57 +0000
Message-ID: <417232.patch.88a07809c8d0@nixpkgs.nixlore.dev>
In-Reply-To: <417232@nixpkgs.nixlore.dev>
References: <417232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417232/commits/88a07809c8d0cfcb8a943be1e50cd9b8b4e76b2f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This runs all PRs in scope to completion, before reporting errors.

(cherry picked from commit c12c91f4658e18d7a79fbf446debf118efb7a4cf)
---
 .github/workflows/labels.yml | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/.github/workflows/labels.yml b/.github/workflows/labels.yml
index 6e025a8a36ce..6bbcdfebcce3 100644
--- a/.github/workflows/labels.yml
+++ b/.github/workflows/labels.yml
@@ -99,7 +99,7 @@ jobs:
                 direction: 'desc',
                 ...prEventCondition
               },
-              async (response, done) => await Promise.all(response.data.map(async (pull_request) => {
+              async (response, done) => (await Promise.allSettled(response.data.map(async (pull_request) => {
                 const log = (k,v) => core.info(`PR #${pull_request.number} - ${k}: ${v}`)
 
                 log('Last updated at', pull_request.updated_at)
@@ -188,7 +188,9 @@ jobs:
                     labels: added
                   })
                 }
-              }))
+              })))
+              .filter(({ status }) => status == 'rejected')
+              .map(({ reason }) => core.setFailed(reason))
             )
 
       - uses: actions/labeler@8558fd74291d67161a8a78ce36a881fa63b766a9 # v5.0.0
