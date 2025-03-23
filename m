From: "John Titor" <50095635+JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] workflows/build-nixos-manual: upload result
Date: Sun, 23 Mar 2025 11:55:54 +0000
Message-ID: <392358.patch.41a5405cfaee@nixpkgs.nixlore.dev>
In-Reply-To: <392358@nixpkgs.nixlore.dev>
References: <392358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392358/commits/41a5405cfaee5887cf6b774546c185f1824b6857
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: John Titor <50095635+JohnRTitor@users.noreply.github.com>
(cherry picked from commit 40609d6eb03742cd901d1f302fd212369f213221)
---
 .github/workflows/manual-nixos-v2.yml | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/.github/workflows/manual-nixos-v2.yml b/.github/workflows/manual-nixos-v2.yml
index 297aecb8ceb5..2681ee4ac488 100644
--- a/.github/workflows/manual-nixos-v2.yml
+++ b/.github/workflows/manual-nixos-v2.yml
@@ -41,3 +41,10 @@ jobs:
           export NIX_PATH=nixpkgs=$(pwd)
           nix-build --option restrict-eval true nixos/release.nix -A manual.x86_64-linux -o result-x86_64-linux
           nix-build --option restrict-eval true nixos/release.nix -A manual.aarch64-linux -o result-aarch64-linux
+
+      - name: Upload NixOS manual
+        uses: actions/upload-artifact@3850ca5b6c832f17a0f754f6293181ebbf4e161d # v3.2.5
+        with:
+          name: nixos-manual-result
+          path: result-**
+          if-no-files-found: error
