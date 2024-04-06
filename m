From: "Will Bush" <will.g.bush@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Optimize check-maintainers-sorted workflow with sparse checkout
Date: Sat, 06 Apr 2024 22:53:49 +0000
Message-ID: <302209.patch.1ec2e2cf1c38@nixpkgs.nixlore.dev>
In-Reply-To: <302209@nixpkgs.nixlore.dev>
References: <302209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302209/commits/1ec2e2cf1c385d8b8706021fd9f6e723128a2823
X-GitHub-Login: willbush
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Only lib and maintainers directories are needed to perform the check.
---
 .github/workflows/check-maintainers-sorted.yaml | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/.github/workflows/check-maintainers-sorted.yaml b/.github/workflows/check-maintainers-sorted.yaml
index eb7d22ea66bb..74012e266365 100644
--- a/.github/workflows/check-maintainers-sorted.yaml
+++ b/.github/workflows/check-maintainers-sorted.yaml
@@ -16,6 +16,10 @@ jobs:
         with:
           # pull_request_target checks out the base branch by default
           ref: refs/pull/${{ github.event.pull_request.number }}/merge
+          # Only these directories to perform the check
+          sparse-checkout: |
+            lib
+            maintainers
       - uses: cachix/install-nix-action@8887e596b4ee1134dae06b98d573bd674693f47c # v26
         with:
           # explicitly enable sandbox
