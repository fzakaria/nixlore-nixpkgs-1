From: "Will Bush" <git@willbush.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] workflows: add concurrency group to check-by-name workflow
Date: Mon, 22 Apr 2024 18:03:57 +0000
Message-ID: <306072.patch.75600cde6bb2@nixpkgs.nixlore.dev>
In-Reply-To: <306072@nixpkgs.nixlore.dev>
References: <306072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306072/commits/75600cde6bb25b0e04d2a10d0fb9aaf975e1da81
X-GitHub-Login: willbush
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On event that triggers the workflow for the matching concurrency group, any
previous runs of the workflow in the same group will be cancelled.
---
 .github/workflows/check-by-name.yml | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/.github/workflows/check-by-name.yml b/.github/workflows/check-by-name.yml
index a5070679c9d0..d063d298cc2a 100644
--- a/.github/workflows/check-by-name.yml
+++ b/.github/workflows/check-by-name.yml
@@ -16,6 +16,13 @@ on:
     # so it shouldn't be a problem
     types: [opened, synchronize, reopened, edited]
 
+# Create a check-by-name concurrency group based on the branch name. if a new
+# commit is pushed to the main branch while a previous run is still in progress,
+# the previous run will be cancelled and the new one will start.
+concurrency:
+  group: check-by-name-${{ github.ref }}
+  cancel-in-progress: true
+
 permissions:
   # We need this permission to cancel the workflow run if there's a merge conflict
   actions: write
