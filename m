From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] workflows/labels: slightly improve logging
Date: Fri, 27 Jun 2025 10:10:01 +0000
Message-ID: <420489.patch.ad1cfc34f3bd@nixpkgs.nixlore.dev>
In-Reply-To: <420489@nixpkgs.nixlore.dev>
References: <420489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420489/commits/ad1cfc34f3bdbe1ebab6dc2705c3674fe0f565a6
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 4e9df2fc31d16dc04dff3d500583e4569c3ff07e)
---
 .github/workflows/labels.yml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/.github/workflows/labels.yml b/.github/workflows/labels.yml
index e1b7bd987cb2..e10f4832d513 100644
--- a/.github/workflows/labels.yml
+++ b/.github/workflows/labels.yml
@@ -247,6 +247,7 @@ jobs:
                   .sort((a,b) => b-a)
                   .at(0) ?? item.created_at
                 )
+                log('latest_event_at', latest_event_at.toISOString())
 
                 const stale_at = new Date(new Date().setDate(new Date().getDate() - 180))
 
