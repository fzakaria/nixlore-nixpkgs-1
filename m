From: "Yaya" <github@uwu.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] gitlab: 17.3.0 -> 17.3.1
Date: Thu, 22 Aug 2024 12:04:24 +0000
Message-ID: <336525.patch.e0325e3a5fcd@nixpkgs.nixlore.dev>
In-Reply-To: <336525@nixpkgs.nixlore.dev>
References: <336525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336525/commits/e0325e3a5fcdfa69bc2d9cb451342d7ae2f27896
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.com/gitlab-org/gitlab/-/blob/v17.3.1-ee/CHANGELOG.md
---
 .../applications/version-management/gitlab/data.json | 12 ++++++------
 .../version-management/gitlab/gitaly/default.nix     |  4 ++--
 .../gitlab/gitlab-pages/default.nix                  |  4 ++--
 .../gitlab/gitlab-workhorse/default.nix              |  2 +-
 4 files changed, 11 insertions(+), 11 deletions(-)

diff --git a/pkgs/applications/version-management/gitlab/data.json b/pkgs/applications/version-management/gitlab/data.json
index 912fd17027ba..1e5f9f8ff835 100644
--- a/pkgs/applications/version-management/gitlab/data.json
+++ b/pkgs/applications/version-management/gitlab/data.json
@@ -1,15 +1,15 @@
 {
-  "version": "17.3.0",
-  "repo_hash": "0dh6qyv5k7xn86x6dkg5zwnd2dyajx0485m26rfbfscw7skhn5rj",
+  "version": "17.3.1",
+  "repo_hash": "05j2nwf1vvhqnd6dqh6x9i7g6swi07qgxr2lry6c2amnr3hscczb",
   "yarn_hash": "1g5xqggdbrxz6ablav119jw8a2v8qdd2cwlbvpygablbcxqak41l",
   "owner": "gitlab-org",
   "repo": "gitlab",
-  "rev": "v17.3.0-ee",
+  "rev": "v17.3.1-ee",
   "passthru": {
-    "GITALY_SERVER_VERSION": "17.3.0",
-    "GITLAB_PAGES_VERSION": "17.3.0",
+    "GITALY_SERVER_VERSION": "17.3.1",
+    "GITLAB_PAGES_VERSION": "17.3.1",
     "GITLAB_SHELL_VERSION": "14.38.0",
     "GITLAB_ELASTICSEARCH_INDEXER_VERSION": "5.2.0",
-    "GITLAB_WORKHORSE_VERSION": "17.3.0"
+    "GITLAB_WORKHORSE_VERSION": "17.3.1"
   }
 }
diff --git a/pkgs/applications/version-management/gitlab/gitaly/default.nix b/pkgs/applications/version-management/gitlab/gitaly/default.nix
index 7d97100db165..3e8178410ee7 100644
--- a/pkgs/applications/version-management/gitlab/gitaly/default.nix
+++ b/pkgs/applications/version-management/gitlab/gitaly/default.nix
@@ -6,7 +6,7 @@
 }:
 
 let
-  version = "17.3.0";
+  version = "17.3.1";
   package_version = "v${lib.versions.major version}";
   gitaly_package = "gitlab.com/gitlab-org/gitaly/${package_version}";
 
@@ -20,7 +20,7 @@ let
       owner = "gitlab-org";
       repo = "gitaly";
       rev = "v${version}";
-      hash = "sha256-WFShcPw2i7/v/8iK4LKPlK9DTkpm/HU3kBsuulKGsoo=";
+      hash = "sha256-fVKzlAt+5dImdvWbHpdGdl6OTs2KE/hMP8iSgRUrpiE=";
     };
 
     vendorHash = "sha256-spfSOOe+9NGu+2ZbEGb93X3HnANEXYbvP73DD6neIXQ=";
diff --git a/pkgs/applications/version-management/gitlab/gitlab-pages/default.nix b/pkgs/applications/version-management/gitlab/gitlab-pages/default.nix
index 1fe47ec6588e..39a61621f566 100644
--- a/pkgs/applications/version-management/gitlab/gitlab-pages/default.nix
+++ b/pkgs/applications/version-management/gitlab/gitlab-pages/default.nix
@@ -2,14 +2,14 @@
 
 buildGoModule rec {
   pname = "gitlab-pages";
-  version = "17.3.0";
+  version = "17.3.1";
 
   # nixpkgs-update: no auto update
   src = fetchFromGitLab {
     owner = "gitlab-org";
     repo = "gitlab-pages";
     rev = "v${version}";
-    hash = "sha256-xM0LdRQRZkKtaxfaJO7rawt6MkLUSeNMFoWVjBocTNQ=";
+    hash = "sha256-yDTiBLq+RO5scuVz5/eClj3WNPW0ZpbWgqwjN5on5Tk=";
   };
 
   vendorHash = "sha256-O8kWiOpgVCUD6DdM95F1b+j4Gv9LTLRdBjByqXWV7Pk=";
diff --git a/pkgs/applications/version-management/gitlab/gitlab-workhorse/default.nix b/pkgs/applications/version-management/gitlab/gitlab-workhorse/default.nix
index 03a770ff91c9..4ff09f606600 100644
--- a/pkgs/applications/version-management/gitlab/gitlab-workhorse/default.nix
+++ b/pkgs/applications/version-management/gitlab/gitlab-workhorse/default.nix
@@ -5,7 +5,7 @@ in
 buildGoModule rec {
   pname = "gitlab-workhorse";
 
-  version = "17.3.0";
+  version = "17.3.1";
 
   # nixpkgs-update: no auto update
   src = fetchFromGitLab {
