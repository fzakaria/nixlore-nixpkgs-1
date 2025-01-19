From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] .github/labeler-no-sync.yml: automatically add backport label for PRs touching `ci/`
Date: Sun, 19 Jan 2025 00:43:42 +0000
Message-ID: <374921.patch.15b3e2d0fed9@nixpkgs.nixlore.dev>
In-Reply-To: <374921@nixpkgs.nixlore.dev>
References: <374921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374921/commits/15b3e2d0fed93b8659fc2f05003cc1ecebe5c7a6
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/labeler-no-sync.yml | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/.github/labeler-no-sync.yml b/.github/labeler-no-sync.yml
index 12080d64b134..95423cbf2d40 100644
--- a/.github/labeler-no-sync.yml
+++ b/.github/labeler-no-sync.yml
@@ -1,6 +1,14 @@
 # This file is used by .github/workflows/labels.yml
 # This version uses `sync-labels: false`, meaning that a non-match will NOT remove the label
 
+"backport: release-24.11":
+  - any:
+    - changed-files:
+      - any-glob-to-any-file:
+        - .github/workflows/*
+        - ci/**/*
+        - "!ci/OWNERS"
+
 "6.topic: policy discussion":
   - any:
     - changed-files:
