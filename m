From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/17] doing: move to by-name
Date: Thu, 21 Nov 2024 08:48:22 +0000
Message-ID: <357828.patch.d6a60466acab@nixpkgs.nixlore.dev>
In-Reply-To: <357828@nixpkgs.nixlore.dev>
References: <357828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357828/commits/d6a60466acab0cebdde1b3b7eb9f3bce44414b4d
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/doing/Gemfile      |  2 -
 pkgs/applications/misc/doing/Gemfile.lock | 25 ----------
 pkgs/applications/misc/doing/default.nix  | 26 ----------
 pkgs/applications/misc/doing/gemset.nix   | 60 -----------------------
 pkgs/by-name/do/doing/Gemfile             |  2 +
 pkgs/by-name/do/doing/Gemfile.lock        | 25 ++++++++++
 pkgs/by-name/do/doing/gemset.nix          | 60 +++++++++++++++++++++++
 pkgs/by-name/do/doing/package.nix         | 26 ++++++++++
 pkgs/top-level/all-packages.nix           |  2 -
 9 files changed, 113 insertions(+), 115 deletions(-)
 delete mode 100644 pkgs/applications/misc/doing/Gemfile
 delete mode 100644 pkgs/applications/misc/doing/Gemfile.lock
 delete mode 100644 pkgs/applications/misc/doing/default.nix
 delete mode 100644 pkgs/applications/misc/doing/gemset.nix
 create mode 100644 pkgs/by-name/do/doing/Gemfile
 create mode 100644 pkgs/by-name/do/doing/Gemfile.lock
 create mode 100644 pkgs/by-name/do/doing/gemset.nix
 create mode 100644 pkgs/by-name/do/doing/package.nix

diff --git a/pkgs/applications/misc/doing/Gemfile b/pkgs/applications/misc/doing/Gemfile
deleted file mode 100644
index 2706a85e9d89..000000000000
--- a/pkgs/applications/misc/doing/Gemfile
+++ /dev/null
@@ -1,2 +0,0 @@
-source 'https://rubygems.org'
-gem 'doing', '1.0.10pre'
diff --git a/pkgs/applications/misc/doing/Gemfile.lock b/pkgs/applications/misc/doing/Gemfile.lock
deleted file mode 100644
index 1b969869f76c..000000000000
--- a/pkgs/applications/misc/doing/Gemfile.lock
+++ /dev/null
@@ -1,25 +0,0 @@
-GEM
-  remote: https://rubygems.org/
-  specs:
-    chronic (0.10.2)
-    deep_merge (1.2.1)
-    doing (1.0.10pre)
-      chronic (~> 0.10, >= 0.10.2)
-      deep_merge
-      gli (~> 2.17.1)
-      haml (= 4.0.3)
-      json (~> 1.8.1)
-    gli (2.17.1)
-    haml (4.0.3)
-      tilt
-    json (1.8.6)
-    tilt (2.0.8)
-
-PLATFORMS
-  ruby
-
-DEPENDENCIES
-  doing (= 1.0.10pre)
-
-BUNDLED WITH
-   2.1.4
diff --git a/pkgs/applications/misc/doing/default.nix b/pkgs/applications/misc/doing/default.nix
deleted file mode 100644
index 2c49361c2bb4..000000000000
--- a/pkgs/applications/misc/doing/default.nix
+++ /dev/null
@@ -1,26 +0,0 @@
-{ lib, bundlerEnv, ruby, bundlerUpdateScript
-}:
-
-bundlerEnv {
-  pname = "doing";
-  version = (import ./gemset.nix).doing.version;
-
-  inherit ruby;
-  gemdir = ./.;
-
-  passthru.updateScript = bundlerUpdateScript "doing";
-
-  meta = with lib; {
-    description = "Command line tool for keeping track of what you’re doing and tracking what you’ve done";
-    longDescription = ''
-      doing is a basic CLI for adding and listing "what was I doing" reminders
-      in a TaskPaper-formatted text file. It allows for multiple
-      sections/categories and flexible output formatting.
-    '';
-    homepage    = "https://brettterpstra.com/projects/doing/";
-    license     = licenses.mit;
-    maintainers = with maintainers; [ ktf nicknovitski ];
-    platforms   = platforms.unix;
-    mainProgram = "doing";
-  };
-}
diff --git a/pkgs/applications/misc/doing/gemset.nix b/pkgs/applications/misc/doing/gemset.nix
deleted file mode 100644
index 1e39123a83ba..000000000000
--- a/pkgs/applications/misc/doing/gemset.nix
+++ /dev/null
@@ -1,60 +0,0 @@
-{
-  chronic = {
-    source = {
-      remotes = ["https://rubygems.org"];
-      sha256 = "1hrdkn4g8x7dlzxwb1rfgr8kw3bp4ywg5l4y4i9c2g5cwv62yvvn";
-      type = "gem";
-    };
-    version = "0.10.2";
-  };
-  deep_merge = {
-    source = {
-      remotes = ["https://rubygems.org"];
-      sha256 = "1q3picw7zx1xdkybmrnhmk2hycxzaa0jv4gqrby1s90dy5n7fmsb";
-      type = "gem";
-    };
-    version = "1.2.1";
-  };
-  doing = {
-    dependencies = ["chronic" "deep_merge" "gli" "haml" "json"];
-    source = {
-      remotes = ["https://rubygems.org"];
-      sha256 = "1y42yc7h45sz9hqj3g1dd77ipx58l7v64i7mrsj3is2f5rszd1rv";
-      type = "gem";
-    };
-    version = "1.0.10pre";
-  };
-  gli = {
-    source = {
-      remotes = ["https://rubygems.org"];
-      sha256 = "0g7g3lxhh2b4h4im58zywj9vcfixfgndfsvp84cr3x67b5zm4kaq";
-      type = "gem";
-    };
-    version = "2.17.1";
-  };
-  haml = {
-    dependencies = ["tilt"];
-    source = {
-      remotes = ["https://rubygems.org"];
-      sha256 = "1l9zhfdk9z7xjfdp108r9fw4xa55hflin7hh3lpafbf9bdz96knr";
-      type = "gem";
-    };
-    version = "4.0.3";
-  };
-  json = {
-    source = {
-      remotes = ["https://rubygems.org"];
-      sha256 = "0qmj7fypgb9vag723w1a49qihxrcf5shzars106ynw2zk352gbv5";
-      type = "gem";
-    };
-    version = "1.8.6";
-  };
-  tilt = {
-    source = {
-      remotes = ["https://rubygems.org"];
-      sha256 = "0020mrgdf11q23hm1ddd6fv691l51vi10af00f137ilcdb2ycfra";
-      type = "gem";
-    };
-    version = "2.0.8";
-  };
-}
diff --git a/pkgs/by-name/do/doing/Gemfile b/pkgs/by-name/do/doing/Gemfile
new file mode 100644
index 000000000000..2706a85e9d89
--- /dev/null
+++ b/pkgs/by-name/do/doing/Gemfile
@@ -0,0 +1,2 @@
+source 'https://rubygems.org'
+gem 'doing', '1.0.10pre'
diff --git a/pkgs/by-name/do/doing/Gemfile.lock b/pkgs/by-name/do/doing/Gemfile.lock
new file mode 100644
index 000000000000..1b969869f76c
--- /dev/null
+++ b/pkgs/by-name/do/doing/Gemfile.lock
@@ -0,0 +1,25 @@
+GEM
+  remote: https://rubygems.org/
+  specs:
+    chronic (0.10.2)
+    deep_merge (1.2.1)
+    doing (1.0.10pre)
+      chronic (~> 0.10, >= 0.10.2)
+      deep_merge
+      gli (~> 2.17.1)
+      haml (= 4.0.3)
+      json (~> 1.8.1)
+    gli (2.17.1)
+    haml (4.0.3)
+      tilt
+    json (1.8.6)
+    tilt (2.0.8)
+
+PLATFORMS
+  ruby
+
+DEPENDENCIES
+  doing (= 1.0.10pre)
+
+BUNDLED WITH
+   2.1.4
diff --git a/pkgs/by-name/do/doing/gemset.nix b/pkgs/by-name/do/doing/gemset.nix
new file mode 100644
index 000000000000..1e39123a83ba
--- /dev/null
+++ b/pkgs/by-name/do/doing/gemset.nix
@@ -0,0 +1,60 @@
+{
+  chronic = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1hrdkn4g8x7dlzxwb1rfgr8kw3bp4ywg5l4y4i9c2g5cwv62yvvn";
+      type = "gem";
+    };
+    version = "0.10.2";
+  };
+  deep_merge = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1q3picw7zx1xdkybmrnhmk2hycxzaa0jv4gqrby1s90dy5n7fmsb";
+      type = "gem";
+    };
+    version = "1.2.1";
+  };
+  doing = {
+    dependencies = ["chronic" "deep_merge" "gli" "haml" "json"];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1y42yc7h45sz9hqj3g1dd77ipx58l7v64i7mrsj3is2f5rszd1rv";
+      type = "gem";
+    };
+    version = "1.0.10pre";
+  };
+  gli = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "0g7g3lxhh2b4h4im58zywj9vcfixfgndfsvp84cr3x67b5zm4kaq";
+      type = "gem";
+    };
+    version = "2.17.1";
+  };
+  haml = {
+    dependencies = ["tilt"];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1l9zhfdk9z7xjfdp108r9fw4xa55hflin7hh3lpafbf9bdz96knr";
+      type = "gem";
+    };
+    version = "4.0.3";
+  };
+  json = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "0qmj7fypgb9vag723w1a49qihxrcf5shzars106ynw2zk352gbv5";
+      type = "gem";
+    };
+    version = "1.8.6";
+  };
+  tilt = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "0020mrgdf11q23hm1ddd6fv691l51vi10af00f137ilcdb2ycfra";
+      type = "gem";
+    };
+    version = "2.0.8";
+  };
+}
diff --git a/pkgs/by-name/do/doing/package.nix b/pkgs/by-name/do/doing/package.nix
new file mode 100644
index 000000000000..2c49361c2bb4
--- /dev/null
+++ b/pkgs/by-name/do/doing/package.nix
@@ -0,0 +1,26 @@
+{ lib, bundlerEnv, ruby, bundlerUpdateScript
+}:
+
+bundlerEnv {
+  pname = "doing";
+  version = (import ./gemset.nix).doing.version;
+
+  inherit ruby;
+  gemdir = ./.;
+
+  passthru.updateScript = bundlerUpdateScript "doing";
+
+  meta = with lib; {
+    description = "Command line tool for keeping track of what you’re doing and tracking what you’ve done";
+    longDescription = ''
+      doing is a basic CLI for adding and listing "what was I doing" reminders
+      in a TaskPaper-formatted text file. It allows for multiple
+      sections/categories and flexible output formatting.
+    '';
+    homepage    = "https://brettterpstra.com/projects/doing/";
+    license     = licenses.mit;
+    maintainers = with maintainers; [ ktf nicknovitski ];
+    platforms   = platforms.unix;
+    mainProgram = "doing";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5c5b92e4b574..f08b302a4f64 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -19102,8 +19102,6 @@ with pkgs;
 
   openbsd = callPackage ../os-specific/bsd/openbsd { };
 
-  doing = callPackage ../applications/misc/doing  { };
-
   alibuild = callPackage ../development/tools/build-managers/alibuild {
     python = python3;
   };
