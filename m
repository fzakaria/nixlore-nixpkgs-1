From: "Rob" <86313040+robert-manchester@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sqlint: update pg_query to 4.2.3; fix build
Date: Fri, 10 Nov 2023 05:43:59 +0000
Message-ID: <266597.patch.3c4f2dd5c2ed@nixpkgs.nixlore.dev>
In-Reply-To: <266597@nixpkgs.nixlore.dev>
References: <266597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266597/commits/3c4f2dd5c2eda0feeace53debd1918f762a8a925
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pg_query was failing due conflicting types for strchrnul. the update
to 4.2.3 fixes this.
---
 pkgs/development/tools/sqlint/Gemfile.lock | 2 +-
 pkgs/development/tools/sqlint/gemset.nix   | 4 ++--
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/sqlint/Gemfile.lock b/pkgs/development/tools/sqlint/Gemfile.lock
index 2449a6038ec1..d1641b9aa4d8 100644
--- a/pkgs/development/tools/sqlint/Gemfile.lock
+++ b/pkgs/development/tools/sqlint/Gemfile.lock
@@ -2,7 +2,7 @@ GEM
   remote: https://rubygems.org/
   specs:
     google-protobuf (3.21.2)
-    pg_query (2.1.3)
+    pg_query (4.2.3)
       google-protobuf (>= 3.19.2)
     sqlint (0.2.1)
       pg_query (~> 2)
diff --git a/pkgs/development/tools/sqlint/gemset.nix b/pkgs/development/tools/sqlint/gemset.nix
index 0bbd8fe00574..6f1ddb2c4312 100644
--- a/pkgs/development/tools/sqlint/gemset.nix
+++ b/pkgs/development/tools/sqlint/gemset.nix
@@ -15,10 +15,10 @@
     platforms = [];
     source = {
       remotes = ["https://rubygems.org"];
-      sha256 = "00bhwkhjy6bkp04313m5il7vd165i3fz0x4jissflf66i164ppgk";
+      sha256 = "sha256-HMmVXHvOjlHhq8EfGVLj2dDxzUwWxYxW7HXVqvHP1pc=";
       type = "gem";
     };
-    version = "2.1.3";
+    version = "4.2.3";
   };
   sqlint = {
     dependencies = ["pg_query"];
