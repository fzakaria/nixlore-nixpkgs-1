From: "Matt McHenry" <github@matt.mchenryfamily.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] timetrap: add explicit bigdecimal dependency
Date: Sat, 14 Sep 2024 02:06:06 +0000
Message-ID: <341721.patch.8c1d086b5ae5@nixpkgs.nixlore.dev>
In-Reply-To: <341721@nixpkgs.nixlore.dev>
References: <341721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341721/commits/8c1d086b5ae5447b88bb5d93880c5a975b74a6c3
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes this warning:

warning: bigdecimal was loaded from the standard library, but will no longer be part of the default gems since Ruby 3.4.0. Add bigdecimal to your Gemfile or gemspec.
---
 pkgs/applications/office/timetrap/Gemfile      |  1 +
 pkgs/applications/office/timetrap/Gemfile.lock |  4 +++-
 pkgs/applications/office/timetrap/gemset.nix   | 10 ++++++++++
 3 files changed, 14 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/office/timetrap/Gemfile b/pkgs/applications/office/timetrap/Gemfile
index 3ce845d11c10..5a70e86f9372 100644
--- a/pkgs/applications/office/timetrap/Gemfile
+++ b/pkgs/applications/office/timetrap/Gemfile
@@ -1,2 +1,3 @@
 source 'https://rubygems.org'
 gem 'timetrap'
+gem 'bigdecimal'
diff --git a/pkgs/applications/office/timetrap/Gemfile.lock b/pkgs/applications/office/timetrap/Gemfile.lock
index 30e48b7febbe..acbe8c7ec8f3 100644
--- a/pkgs/applications/office/timetrap/Gemfile.lock
+++ b/pkgs/applications/office/timetrap/Gemfile.lock
@@ -1,6 +1,7 @@
 GEM
   remote: https://rubygems.org/
   specs:
+    bigdecimal (3.1.8)
     chronic (0.10.2)
     sequel (5.30.0)
     sqlite3 (1.4.2)
@@ -13,7 +14,8 @@ PLATFORMS
   ruby
 
 DEPENDENCIES
+  bigdecimal
   timetrap
 
 BUNDLED WITH
-   2.1.4
+   2.5.16
diff --git a/pkgs/applications/office/timetrap/gemset.nix b/pkgs/applications/office/timetrap/gemset.nix
index d1655e0695c1..418234ab93ed 100644
--- a/pkgs/applications/office/timetrap/gemset.nix
+++ b/pkgs/applications/office/timetrap/gemset.nix
@@ -1,4 +1,14 @@
 {
+  bigdecimal = {
+    groups = ["default"];
+    platforms = [];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1gi7zqgmqwi5lizggs1jhc3zlwaqayy9rx2ah80sxy24bbnng558";
+      type = "gem";
+    };
+    version = "3.1.8";
+  };
   chronic = {
     groups = ["default"];
     platforms = [];
