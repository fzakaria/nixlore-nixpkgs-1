From: "John Titor" <50095635+JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/13] workflows/periodic-merges: explicitly inherit the secrets
Date: Sat, 01 Feb 2025 10:47:03 +0000
Message-ID: <378508.patch.0e8dc9b92773@nixpkgs.nixlore.dev>
In-Reply-To: <378508@nixpkgs.nixlore.dev>
References: <378508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378508/commits/0e8dc9b9277345f4089b08c392f3f85661a3e1d7
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently since we are callling a reusable workflow here, we need to explicitly pass the secrets. :(

(cherry picked from commit 38ebbf7c4fc018170ac80582f83eb076694ab010)
---
 .github/workflows/periodic-merge-24h.yml | 1 +
 .github/workflows/periodic-merge-6h.yml  | 1 +
 2 files changed, 2 insertions(+)

diff --git a/.github/workflows/periodic-merge-24h.yml b/.github/workflows/periodic-merge-24h.yml
index c2bae9d5b9b9..9090eb17a965 100644
--- a/.github/workflows/periodic-merge-24h.yml
+++ b/.github/workflows/periodic-merge-24h.yml
@@ -37,3 +37,4 @@ jobs:
     with:
       from: ${{ matrix.pairs.from }}
       into: ${{ matrix.pairs.into }}
+    secrets: inherit
diff --git a/.github/workflows/periodic-merge-6h.yml b/.github/workflows/periodic-merge-6h.yml
index fcdc3994b7f7..f7ffec99a4df 100644
--- a/.github/workflows/periodic-merge-6h.yml
+++ b/.github/workflows/periodic-merge-6h.yml
@@ -35,3 +35,4 @@ jobs:
     with:
       from: ${{ matrix.pairs.from }}
       into: ${{ matrix.pairs.into }}
+    secrets: inherit
