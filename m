From: "Johannes Kirschbauer" <hsjobeki@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] fix(ci/eval-stats): resolve prResult symlink
Date: Tue, 06 May 2025 20:36:04 +0000
Message-ID: <404744.patch.4031c49fc2a5@nixpkgs.nixlore.dev>
In-Reply-To: <404744@nixpkgs.nixlore.dev>
References: <404744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404744/commits/4031c49fc2a5794e938fd65d65d4158be704bdf5
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
 
