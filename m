From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "redmine: Move optional gems to Gemfile.local" (#424140)
Date: Fri, 11 Jul 2025 10:51:16 +0000
Message-ID: <424285.patch.c7184b3702fe@nixpkgs.nixlore.dev>
In-Reply-To: <424285@nixpkgs.nixlore.dev>
References: <424285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424285/commits/c7184b3702fe719a4e9042c7399c7838868b8330
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 8e690ed6fc02c77488d3cd3d811b5d9ded400b8b.

See https://github.com/NixOS/nixpkgs/issues/421178

At the time of the initial commit the change worked but for currently unknown reasons it broke ~2 weeks after.

(cherry picked from commit d21825f9cf895942e057230c56625e2290d1b149)
---
 pkgs/by-name/re/redmine/Gemfile       | 2 ++
 pkgs/by-name/re/redmine/Gemfile.local | 1 -
 2 files changed, 2 insertions(+), 1 deletion(-)
 delete mode 100644 pkgs/by-name/re/redmine/Gemfile.local

diff --git a/pkgs/by-name/re/redmine/Gemfile b/pkgs/by-name/re/redmine/Gemfile
index 19138ab112f1..8d0d2183e7a2 100644
--- a/pkgs/by-name/re/redmine/Gemfile
+++ b/pkgs/by-name/re/redmine/Gemfile
@@ -82,6 +82,8 @@ group :test do
   gem 'bundle-audit', require: false
 end
 
+gem "webrick"
+
 local_gemfile = File.join(File.dirname(__FILE__), "Gemfile.local")
 if File.exist?(local_gemfile)
   eval_gemfile local_gemfile
diff --git a/pkgs/by-name/re/redmine/Gemfile.local b/pkgs/by-name/re/redmine/Gemfile.local
deleted file mode 100644
index 192455d12b9b..000000000000
--- a/pkgs/by-name/re/redmine/Gemfile.local
+++ /dev/null
@@ -1 +0,0 @@
-gem 'webrick'
