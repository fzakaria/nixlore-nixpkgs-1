From: "Leona Maroni" <dev@leona.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 018/100] workflows/periodic-merges: integrate with staging-25.05
Date: Wed, 14 May 2025 10:23:21 +0000
Message-ID: <406990.patch.9d69b3d8b0d9@nixpkgs.nixlore.dev>
In-Reply-To: <406990@nixpkgs.nixlore.dev>
References: <406990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406990/commits/9d69b3d8b0d9012c04fc7b3ce223f8157f741604
X-GitHub-Login: chillcicada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For now this uses master as root before branch-off.
---
 .github/workflows/periodic-merge-24h.yml | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/.github/workflows/periodic-merge-24h.yml b/.github/workflows/periodic-merge-24h.yml
index 9090eb17a965..7461992ec594 100644
--- a/.github/workflows/periodic-merge-24h.yml
+++ b/.github/workflows/periodic-merge-24h.yml
@@ -31,6 +31,10 @@ jobs:
             into: staging-next-24.11
           - from: staging-next-24.11
             into: staging-24.11
+          - from: master
+            into: staging-next-25.05
+          - from: staging-next-25.05
+            into: staging-25.05
           - from: master staging
             into: haskell-updates
     uses: ./.github/workflows/periodic-merge.yml
