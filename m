From: "John Titor" <50095635+JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] workflows/eval: add swap to tackle recent borderline OOM
Date: Sun, 05 Jan 2025 17:56:44 +0000
Message-ID: <371203.patch.9ccdc413e40b@nixpkgs.nixlore.dev>
In-Reply-To: <371203@nixpkgs.nixlore.dev>
References: <371203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371203/commits/9ccdc413e40b4c4c5dd2cf03822e9c13ce9e7d2e
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removed in https://github.com/NixOS/nixpkgs/pull/356023#discussion_r1844961453

Due to https://github.com/NixOS/nixpkgs/issues/355847#issuecomment-2566688172 https://github.com/NixOS/nixpkgs/issues/355847#issuecomment-2559907806 https://github.com/NixOS/nixpkgs/issues/355847#issuecomment-2543915995
---
 .github/workflows/eval.yml | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/.github/workflows/eval.yml b/.github/workflows/eval.yml
index d0e5a8781ebe..d312f78a4c7e 100644
--- a/.github/workflows/eval.yml
+++ b/.github/workflows/eval.yml
@@ -85,6 +85,13 @@ jobs:
       matrix:
         system: ${{ fromJSON(needs.attrs.outputs.systems) }}
     steps:
+      - name: Enable swap
+        run: |
+          sudo fallocate -l 10G /swapfile
+          sudo chmod 600 /swapfile
+          sudo mkswap /swapfile
+          sudo swapon /swapfile
+
       - name: Download the list of all attributes
         uses: actions/download-artifact@fa0a91b85d4f404e444e00e005971372dc801d16 # v4.1.8
         with:
