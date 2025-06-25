From: "Leona Maroni" <dev@leona.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitlab: 17.11.4 -> 17.11.5
Date: Wed, 25 Jun 2025 11:00:32 +0000
Message-ID: <419843.patch.320af1432408@nixpkgs.nixlore.dev>
In-Reply-To: <419843@nixpkgs.nixlore.dev>
References: <419843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419843/commits/320af143240899657768873b55903e644a543d92
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://about.gitlab.com/releases/2025/06/25/patch-release-gitlab-18-1-1-released/
---
 .../applications/version-management/gitlab/data.json | 12 ++++++------
 .../gitlab/gitlab-workhorse/default.nix              |  2 +-
 pkgs/by-name/gi/gitaly/package.nix                   |  4 ++--
 pkgs/by-name/gi/gitlab-pages/package.nix             |  4 ++--
 4 files changed, 11 insertions(+), 11 deletions(-)

diff --git a/pkgs/applications/version-management/gitlab/data.json b/pkgs/applications/version-management/gitlab/data.json
index e754b2d77833..7096080ac454 100644
--- a/pkgs/applications/version-management/gitlab/data.json
+++ b/pkgs/applications/version-management/gitlab/data.json
@@ -1,15 +1,15 @@
 {
-  "version": "17.11.4",
-  "repo_hash": "0whfpfds6al7g631i216s097r1hiia2qmf9qws6ip2c7mvqp0hfl",
+  "version": "17.11.5",
+  "repo_hash": "0kh8a5ibzxkh94kkh5f5ga9zm97rqfai7msd002r8jliqid689yp",
   "yarn_hash": "0z06jaxqbg2wnq7yhpkba0cpxp4w4iy2cxla8nhc6kgx49xk179v",
   "owner": "gitlab-org",
   "repo": "gitlab",
-  "rev": "v17.11.4-ee",
+  "rev": "v17.11.5-ee",
   "passthru": {
-    "GITALY_SERVER_VERSION": "17.11.4",
-    "GITLAB_PAGES_VERSION": "17.11.4",
+    "GITALY_SERVER_VERSION": "17.11.5",
+    "GITLAB_PAGES_VERSION": "17.11.5",
     "GITLAB_SHELL_VERSION": "14.42.0",
     "GITLAB_ELASTICSEARCH_INDEXER_VERSION": "5.5.0",
-    "GITLAB_WORKHORSE_VERSION": "17.11.4"
+    "GITLAB_WORKHORSE_VERSION": "17.11.5"
   }
 }
diff --git a/pkgs/applications/version-management/gitlab/gitlab-workhorse/default.nix b/pkgs/applications/version-management/gitlab/gitlab-workhorse/default.nix
index a5145839397c..723c0e00f808 100644
--- a/pkgs/applications/version-management/gitlab/gitlab-workhorse/default.nix
+++ b/pkgs/applications/version-management/gitlab/gitlab-workhorse/default.nix
@@ -10,7 +10,7 @@ in
 buildGoModule rec {
   pname = "gitlab-workhorse";
 
-  version = "17.11.4";
+  version = "17.11.5";
 
   # nixpkgs-update: no auto update
   src = fetchFromGitLab {
diff --git a/pkgs/by-name/gi/gitaly/package.nix b/pkgs/by-name/gi/gitaly/package.nix
index d3d6396baabf..4f0ca4c1c3a2 100644
--- a/pkgs/by-name/gi/gitaly/package.nix
+++ b/pkgs/by-name/gi/gitaly/package.nix
@@ -7,7 +7,7 @@
 }:
 
 let
-  version = "17.11.4";
+  version = "17.11.5";
   package_version = "v${lib.versions.major version}";
   gitaly_package = "gitlab.com/gitlab-org/gitaly/${package_version}";
 
@@ -21,7 +21,7 @@ let
       owner = "gitlab-org";
       repo = "gitaly";
       rev = "v${version}";
-      hash = "sha256-87uTSq9hOnqScEWIliBuD3l2yGB2sMw8kbJyLE/y3pY=";
+      hash = "sha256-+jSqhojC9d8253QhbduLBwAFQfAjE2uD+bG28sXnRHc=";
     };
 
     vendorHash = "sha256-ExqgxukFKXq/Z//hGSoDevfpJiNbVHhind63os1/3Fk=";
diff --git a/pkgs/by-name/gi/gitlab-pages/package.nix b/pkgs/by-name/gi/gitlab-pages/package.nix
index 8858d5a47cb3..c6c3ce909cd7 100644
--- a/pkgs/by-name/gi/gitlab-pages/package.nix
+++ b/pkgs/by-name/gi/gitlab-pages/package.nix
@@ -6,14 +6,14 @@
 
 buildGoModule rec {
   pname = "gitlab-pages";
-  version = "17.11.4";
+  version = "17.11.5";
 
   # nixpkgs-update: no auto update
   src = fetchFromGitLab {
     owner = "gitlab-org";
     repo = "gitlab-pages";
     rev = "v${version}";
-    hash = "sha256-weC0LguQi76p1Ci3CNJHa50dTq88o6rwBbvfmoI4lUc=";
+    hash = "sha256-6XqEh4k7taGGHw7WoBFVQjV+79v76GqBAXYw/pZtkBo=";
   };
 
   vendorHash = "sha256-jCuLRXr7WHGxbXVg2JB1vp9WiNaLgsIJ6GJSS4QrlwY=";
