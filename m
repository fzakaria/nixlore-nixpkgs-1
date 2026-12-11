From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] versitygw: fix broken tests
Date: Fri, 11 Dec 2026 15:08:52 +0000
Message-ID: <600848.patch.6a2e1457cd4b@nixpkgs.nixlore.dev>
In-Reply-To: <600848@nixpkgs.nixlore.dev>
References: <600848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600848/commits/6a2e1457cd4b7ecb2d086d94a44da04991bd28b0
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 4abfee9ee344fa2484915c96716461ea0f238490)

Assisted-By: OpenAI GPT-6.2 Sol in omp/19.4.11
---
 pkgs/by-name/ve/versitygw/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ve/versitygw/package.nix b/pkgs/by-name/ve/versitygw/package.nix
index 8f3726d80e48..f34f2398d6af 100644
--- a/pkgs/by-name/ve/versitygw/package.nix
+++ b/pkgs/by-name/ve/versitygw/package.nix
@@ -45,6 +45,9 @@ buildGoModule (finalAttrs: {
         # requires real s3
         "^TestIntegration$"
 
+        # filesystem dependent
+        "^TestFallocSkipsCachedBucket$"
+
         # requires extended attributes
         "^TestObjectPublishLockHonorsContextWhileWaiting$"
         "^TestFsyncPutObject"
@@ -65,6 +68,8 @@ buildGoModule (finalAttrs: {
         "^TestFileToObjSkipsEntryWhoseInfoIsGone$"
         "^TestLiveObjVersionIdObjectRemoved$"
         "^TestHeadObjectDeleteMarker$"
+
+        # any skips after this will be ignored
         "/xattr$"
       ];
     in
