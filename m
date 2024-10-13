From: "Antoine du Hamel" <duhamelantoine1995@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nodejs: do not skip passing tests
Date: Sun, 13 Oct 2024 12:15:12 +0000
Message-ID: <348249.patch.126f5a6afc4e@nixpkgs.nixlore.dev>
In-Reply-To: <348249@nixpkgs.nixlore.dev>
References: <348249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348249/commits/126f5a6afc4e0bb0575f7d6501053094f1f94d6d
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/web/nodejs/nodejs.nix | 21 ---------------------
 1 file changed, 21 deletions(-)

diff --git a/pkgs/development/web/nodejs/nodejs.nix b/pkgs/development/web/nodejs/nodejs.nix
index 86d5897f8e62..132d75553f94 100644
--- a/pkgs/development/web/nodejs/nodejs.nix
+++ b/pkgs/development/web/nodejs/nodejs.nix
@@ -301,32 +301,11 @@ let
       "CI_SKIP_TESTS=${lib.concatStringsSep "," ([
         "test-child-process-exec-env"
         "test-child-process-uid-gid"
-        "test-fs-write-stream-eagain"
         "test-process-euid-egid"
         "test-process-initgroups"
         "test-process-setgroups"
         "test-process-uid-gid"
         "test-setproctitle"
-        # This is a bit weird, but for some reason fs watch tests fail with
-        # sandbox.
-        "test-fs-promises-watch"
-        "test-fs-watch"
-        "test-fs-watch-encoding"
-        "test-fs-watch-non-recursive"
-        "test-fs-watch-recursive-add-file"
-        "test-fs-watch-recursive-add-file-to-existing-subfolder"
-        "test-fs-watch-recursive-add-file-to-new-folder"
-        "test-fs-watch-recursive-add-file-with-url"
-        "test-fs-watch-recursive-add-folder"
-        "test-fs-watch-recursive-assert-leaks"
-        "test-fs-watch-recursive-promise"
-        "test-fs-watch-recursive-symlink"
-        "test-fs-watch-recursive-sync-write"
-        "test-fs-watch-recursive-update-file"
-        "test-fs-watchfile"
-        "test-runner-run"
-        "test-runner-watch-mode"
-        "test-watch-mode-files_watcher"
       ] ++ lib.optionals (!lib.versionAtLeast version "22") [
         "test-tls-multi-key"
       ] ++ lib.optionals stdenv.buildPlatform.isDarwin [
