From: "Leona Maroni" <dev@leona.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] workflows/periodic-merges: integrate with staging-25.05
Date: Tue, 13 May 2025 15:49:05 +0000
Message-ID: <406776.patch.f08cc292f438@nixpkgs.nixlore.dev>
In-Reply-To: <406776@nixpkgs.nixlore.dev>
References: <406776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406776/commits/f08cc292f4388eaa55e5d61739e7efd30d4b76ae
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For now this uses master as root before branch-off.

(cherry picked from commit 86de96dbc1a8e65bc5f02b98d708315c0ec0fc02)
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
