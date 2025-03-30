From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ci/keep-sorted: friendlier error message
Date: Sun, 30 Mar 2025 13:30:06 +0000
Message-ID: <394609.patch.05fd254b8948@nixpkgs.nixlore.dev>
In-Reply-To: <394609@nixpkgs.nixlore.dev>
References: <394609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394609/commits/05fd254b8948fbc041c0b8bf32f8fb09cb2f8e2c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c275aceed168cdf3a852a8ff45773b24040ad101)
---
 .github/workflows/keep-sorted.yml | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/.github/workflows/keep-sorted.yml b/.github/workflows/keep-sorted.yml
index fbc39889b87b..c49b3c173b03 100644
--- a/.github/workflows/keep-sorted.yml
+++ b/.github/workflows/keep-sorted.yml
@@ -33,8 +33,8 @@ jobs:
           nix_path: nixpkgs=${{ env.url }}
 
       - name: Install keep-sorted
-        run: "nix-env -f '<nixpkgs>' -iAP keep-sorted"
+        run: "nix-env -f '<nixpkgs>' -iAP keep-sorted jq"
 
       - name: Check that Nix files are sorted
         run: |
-          git ls-files | xargs keep-sorted --mode lint
+          git ls-files | xargs keep-sorted --mode lint | jq --raw-output '.[] | "Please make sure any new entries in \(.path) are sorted alphabetically."'
