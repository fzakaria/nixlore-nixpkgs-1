From: "Matt Sturgeon" <matt@sturgeon.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] workflows/labels: handle null reviewer
Date: Tue, 17 Jun 2025 20:26:47 +0000
Message-ID: <417644.patch.2590c06f094d@nixpkgs.nixlore.dev>
In-Reply-To: <417644@nixpkgs.nixlore.dev>
References: <417644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417644/commits/2590c06f094df8501f4eb2fac30151fd7e0586d9
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Review user can be null when the user has deleted their account since
posting the review.

Fixes #417627

(cherry picked from commit 2116e927dae5cfb208666ffbd2daf706d7857c3d)
---
 .github/workflows/labels.yml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/.github/workflows/labels.yml b/.github/workflows/labels.yml
index 2ae77cf01421..6f31c58e951e 100644
--- a/.github/workflows/labels.yml
+++ b/.github/workflows/labels.yml
@@ -201,7 +201,7 @@ jobs:
                       pull_number: pull_request.number
                     }))
                     .filter(review => review.state == 'APPROVED')
-                    .map(review => review.user.id)
+                    .map(review => review.user?.id)
                   )
 
                   const maintainers = new Set(Object.keys(
