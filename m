From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] mastodon: downgrade bundler version
Date: Fri, 14 Mar 2025 00:33:25 +0000
Message-ID: <389693.patch.475081e8d9e4@nixpkgs.nixlore.dev>
In-Reply-To: <389693@nixpkgs.nixlore.dev>
References: <389693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389693/commits/475081e8d9e4a8e9d483a6981456c40f4fc8fc38
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../mastodon/downgrade-bundler-version.patch  | 23 +++++++++++++++++++
 pkgs/servers/mastodon/source.nix              |  2 +-
 2 files changed, 24 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/servers/mastodon/downgrade-bundler-version.patch

diff --git a/pkgs/servers/mastodon/downgrade-bundler-version.patch b/pkgs/servers/mastodon/downgrade-bundler-version.patch
new file mode 100644
index 000000000000..8eaa71e2811e
--- /dev/null
+++ b/pkgs/servers/mastodon/downgrade-bundler-version.patch
@@ -0,0 +1,23 @@
+From 02aa830dc7771978acd224a9ac7b7ad61fe446c2 Mon Sep 17 00:00:00 2001
+Date: Sat, 22 Mar 2025 11:51:47 +0100
+Subject: [PATCH] Downgrade bundler version
+
+NixOS stable does not need the support of Ruby 3.4 that was added in
+bcfd6ab3e44697f4df5fbdf8566a7c66fe00a353.
+---
+ Gemfile.lock | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/Gemfile.lock b/Gemfile.lock
+index cdd6b15dc..7d19c11ef 100644
+--- a/Gemfile.lock
++++ b/Gemfile.lock
+@@ -1065,4 +1065,4 @@ RUBY VERSION
+    ruby 3.3.4p94
+ 
+ BUNDLED WITH
+-   2.6.5
++   2.5.18
+-- 
+2.49.0
+
diff --git a/pkgs/servers/mastodon/source.nix b/pkgs/servers/mastodon/source.nix
index a83b99514390..f3e751f8e143 100644
--- a/pkgs/servers/mastodon/source.nix
+++ b/pkgs/servers/mastodon/source.nix
@@ -14,7 +14,7 @@ in
     rev = "v${version}";
     hash = "sha256-cTJmSrQ+xlDfrAyHKeiIvrUOgAh9DQT2NNizN8XT3P0=";
   };
-  patches = patches ++ [ ];
+  patches = patches ++ [ ./downgrade-bundler-version.patch ];
 })
 // {
   inherit version;
