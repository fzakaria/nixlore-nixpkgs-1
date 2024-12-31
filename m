From: "nicoo" <nicoo@mur.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] emptyFile: use `builtins.path` rather than `runCommand`
Date: Tue, 31 Dec 2024 14:09:27 +0000
Message-ID: <369679.patch.d44a94a04770@nixpkgs.nixlore.dev>
In-Reply-To: <369679@nixpkgs.nixlore.dev>
References: <369679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369679/commits/d44a94a0477038bc897f1f4c052f4a39020186fa
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As [suggested] by Philip Taron.
[suggested]: https://github.com/NixOS/nixpkgs/pull/333236#discussion_r1716098538
---
 pkgs/build-support/trivial-builders/default.nix | 11 +++++------
 pkgs/build-support/trivial-builders/emptyFile   |  0
 2 files changed, 5 insertions(+), 6 deletions(-)
 create mode 100644 pkgs/build-support/trivial-builders/emptyFile

diff --git a/pkgs/build-support/trivial-builders/default.nix b/pkgs/build-support/trivial-builders/default.nix
index be67b7b177ac..0bc2bc07674a 100644
--- a/pkgs/build-support/trivial-builders/default.nix
+++ b/pkgs/build-support/trivial-builders/default.nix
@@ -886,12 +886,11 @@ rec {
 
   # TODO: move docs to Nixpkgs manual
   /* An immutable file in the store with a length of 0 bytes. */
-  emptyFile = runCommand "empty-file"
-    {
-      outputHash = "sha256-d6xi4mKdjkX2JFicDIv5niSzpyI0m/Hnm8GGAIU04kY=";
-      outputHashMode = "recursive";
-      preferLocalBuild = true;
-    } "touch $out";
+  emptyFile = builtins.path {
+    name = "empty-file";
+    path = ./emptyFile;  # can't be /dev/null, which is a character device file
+    sha256 = "d6xi4mKdjkX2JFicDIv5niSzpyI0m/Hnm8GGAIU04kY=";
+  };
 
   # TODO: move docs to Nixpkgs manual
   /* An immutable empty directory in the store. */
diff --git a/pkgs/build-support/trivial-builders/emptyFile b/pkgs/build-support/trivial-builders/emptyFile
new file mode 100644
index 000000000000..e69de29bb2d1
