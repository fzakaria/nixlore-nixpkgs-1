From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] versitygw: skip tests requiring extended attributes
Date: Fri, 11 Dec 2026 15:08:51 +0000
Message-ID: <600848.patch.c7f81de67949@nixpkgs.nixlore.dev>
In-Reply-To: <600848@nixpkgs.nixlore.dev>
References: <600848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600848/commits/c7f81de67949309608425b7b88a3bb439b119292
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-By: OpenAI GPT-6.1 Sol high in omp/18.16.0

(cherry picked from commit 4d4f261c22f49d51e72cbfe21ac50197b471d86f)

Assisted-By: OpenAI GPT-6.2 Sol in omp/19.4.11
---
 pkgs/by-name/ve/versitygw/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/ve/versitygw/package.nix b/pkgs/by-name/ve/versitygw/package.nix
index dfa6bab86465..8f3726d80e48 100644
--- a/pkgs/by-name/ve/versitygw/package.nix
+++ b/pkgs/by-name/ve/versitygw/package.nix
@@ -56,6 +56,15 @@ buildGoModule (finalAttrs: {
         "^TestExcludeDirsCaseAgrees$"
         "^TestExcludedDirKeysReserved$"
         "^TestExcludeDirsEmptyKeysAllowed$"
+        "^TestGetObjectRemovedBeforeOpen$"
+        "^TestGetObjectPreReadOrder$"
+        "^TestGetObjectPreReadVersion$"
+        "^TestGetObjectPreReadDirObject$"
+        "^TestListBucketsVisibilityBackendCalls$"
+        "^TestListObjectsSkipsEntryWhoseDirIsGone$"
+        "^TestFileToObjSkipsEntryWhoseInfoIsGone$"
+        "^TestLiveObjVersionIdObjectRemoved$"
+        "^TestHeadObjectDeleteMarker$"
         "/xattr$"
       ];
     in
