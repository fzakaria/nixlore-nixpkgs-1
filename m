From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] workflows/get-merge-commit: fix actionlint warning
Date: Tue, 13 May 2025 06:41:51 +0000
Message-ID: <406681.patch.4dad7bd07f4b@nixpkgs.nixlore.dev>
In-Reply-To: <406681@nixpkgs.nixlore.dev>
References: <406681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406681/commits/4dad7bd07f4b82b97a7c0543e34e9ddba92ba4ee
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit afc3b33403dc2ba5a5ba51f214e14b2cede30bb6)
---
 .github/workflows/get-merge-commit.yml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/.github/workflows/get-merge-commit.yml b/.github/workflows/get-merge-commit.yml
index 7d8dd03fbf66..d39e2ad3acfc 100644
--- a/.github/workflows/get-merge-commit.yml
+++ b/.github/workflows/get-merge-commit.yml
@@ -40,7 +40,7 @@ jobs:
               ;;
             pull_request_target)
               if commits=$(base/ci/get-merge-commit.sh ${{ github.repository }} ${{ github.event.number }}); then
-                echo "Checking the commits:\n$commits"
+                echo -e "Checking the commits:\n$commits"
                 echo "$commits" >> "$GITHUB_OUTPUT"
               else
                 # Skipping so that no notifications are sent
