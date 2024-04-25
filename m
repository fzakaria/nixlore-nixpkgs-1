From: "Will Bush" <git@willbush.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] workflows: add concurrency group to check-by-name workflow (again)
Date: Thu, 25 Apr 2024 06:32:20 +0000
Message-ID: <306719.patch.16121d4dc6f9@nixpkgs.nixlore.dev>
In-Reply-To: <306719@nixpkgs.nixlore.dev>
References: <306719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306719/commits/16121d4dc6f91aee6361ebc1b8ad0f063f1fb10f
X-GitHub-Login: willbush
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the second attempt to add a concurrency group to the check-by-name in
hopes that it will reduce unnecessary load on the CI system (wasted electricity)
despite free cost.

first attempt: https://github.com/NixOS/nixpkgs/pull/306072
revert: https://github.com/NixOS/nixpkgs/pull/306430
---
 .github/workflows/check-by-name.yml | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/.github/workflows/check-by-name.yml b/.github/workflows/check-by-name.yml
index 38e63f32237a..5863d0186f9b 100644
--- a/.github/workflows/check-by-name.yml
+++ b/.github/workflows/check-by-name.yml
@@ -20,6 +20,13 @@ permissions:
   # We need this permission to cancel the workflow run if there's a merge conflict
   actions: write
 
+# Create a check-by-name concurrency group based on the pull request number. if
+# an event triggers a run on the same PR while a previous run is still in
+# progress, the previous run will be canceled and the new one will start.
+concurrency:
+  group: check-by-name-${{ github.event.pull_request.number }}
+  cancel-in-progress: true
+
 jobs:
   check:
     # This needs to be x86_64-linux, because we depend on the tooling being pre-built in the GitHub releases
