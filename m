From: "Johannes Kirschbauer" <hsjobeki@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] fix(ci/eval-stats): resolve prResult symlink
Date: Wed, 07 May 2025 17:06:55 +0000
Message-ID: <404983.patch.c87f23db8333@nixpkgs.nixlore.dev>
In-Reply-To: <404983@nixpkgs.nixlore.dev>
References: <404983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404983/commits/c87f23db833365d3630a7fd86b1fcd071e7deac2
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c8276114ac18237c8fcf5a2e416578aab58eb393)
---
 .github/workflows/eval.yml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/.github/workflows/eval.yml b/.github/workflows/eval.yml
index 1c823b519585..e5fa2732a757 100644
--- a/.github/workflows/eval.yml
+++ b/.github/workflows/eval.yml
@@ -219,7 +219,7 @@ jobs:
           # Use the target branch to get accurate maintainer info
           nix-build target/ci -A eval.compare \
             --arg beforeResultDir ./targetResult \
-            --arg afterResultDir ./prResult \
+            --arg afterResultDir $(realpath prResult) \
             --arg touchedFilesJson ./touched-files.json \
             -o comparison
 
