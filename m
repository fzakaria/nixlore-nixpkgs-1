From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] redmine: Move optional gems to Gemfile.local
Date: Sat, 31 May 2025 12:58:33 +0000
Message-ID: <412665.patch.7a22f2b6cae1@nixpkgs.nixlore.dev>
In-Reply-To: <412665@nixpkgs.nixlore.dev>
References: <412665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412665/commits/7a22f2b6cae193724562d1b74715e26efcf03530
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In order to make the diff of the original Gemfile and this one a bit
smaller, use Gemfile.local for optional gems like webrick.

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 pkgs/by-name/re/redmine/Gemfile       | 2 --
 pkgs/by-name/re/redmine/Gemfile.local | 1 +
 2 files changed, 1 insertion(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/re/redmine/Gemfile.local

diff --git a/pkgs/by-name/re/redmine/Gemfile b/pkgs/by-name/re/redmine/Gemfile
index 8d0d2183e7a2..19138ab112f1 100644
--- a/pkgs/by-name/re/redmine/Gemfile
+++ b/pkgs/by-name/re/redmine/Gemfile
@@ -82,8 +82,6 @@ group :test do
   gem 'bundle-audit', require: false
 end
 
-gem "webrick"
-
 local_gemfile = File.join(File.dirname(__FILE__), "Gemfile.local")
 if File.exist?(local_gemfile)
   eval_gemfile local_gemfile
diff --git a/pkgs/by-name/re/redmine/Gemfile.local b/pkgs/by-name/re/redmine/Gemfile.local
new file mode 100644
index 000000000000..192455d12b9b
--- /dev/null
+++ b/pkgs/by-name/re/redmine/Gemfile.local
@@ -0,0 +1 @@
+gem 'webrick'
