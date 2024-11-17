From: "Atemu" <git@atemu.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fetchgit: nudge to update the manual when modifying parameters
Date: Sun, 17 Nov 2024 16:40:01 +0000
Message-ID: <356759.patch.f5f791079726@nixpkgs.nixlore.dev>
In-Reply-To: <356759@nixpkgs.nixlore.dev>
References: <356759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356759/commits/f5f7910797265ab5f7ae62f6aad0ad5b5ef648ff
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Many parameters added over the past many years were not documented in the
manual. People likely simple didn't think to do that, so let's nudge them.

(cherry picked from commit ee97de3be97fe96c32489c60fa58c164eae2d0c9)
---
 pkgs/build-support/fetchgit/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/build-support/fetchgit/default.nix b/pkgs/build-support/fetchgit/default.nix
index 1b000fb49a99..4c40cbcef7e1 100644
--- a/pkgs/build-support/fetchgit/default.nix
+++ b/pkgs/build-support/fetchgit/default.nix
@@ -11,6 +11,8 @@
   in "${if matched == null then base else builtins.head matched}${appendShort}";
 in
 lib.makeOverridable (lib.fetchers.withNormalizedHash { } (
+# NOTE Please document parameter additions or changes in
+#   doc/build-helpers/fetchers.chapter.md
 { url, rev ? "HEAD", leaveDotGit ? deepClone
 , outputHash ? lib.fakeHash, outputHashAlgo ? null
 , fetchSubmodules ? true, deepClone ? false
