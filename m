From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] anystyle-cli: Migrate to by-name
Date: Wed, 07 May 2025 15:49:22 +0000
Message-ID: <404957.patch.37e09288527b@nixpkgs.nixlore.dev>
In-Reply-To: <404957@nixpkgs.nixlore.dev>
References: <404957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404957/commits/37e09288527b2c960a81c6b813411bbbf1e435ae
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/anystyle-cli/Gemfile      |   2 +
 pkgs/by-name/an/anystyle-cli/Gemfile.lock |  36 ++++++
 pkgs/by-name/an/anystyle-cli/gemset.nix   | 142 ++++++++++++++++++++++
 pkgs/by-name/an/anystyle-cli/package.nix  |  25 ++++
 pkgs/tools/misc/anystyle-cli/Gemfile      |   2 -
 pkgs/tools/misc/anystyle-cli/Gemfile.lock |  36 ------
 pkgs/tools/misc/anystyle-cli/default.nix  |  25 ----
 pkgs/tools/misc/anystyle-cli/gemset.nix   | 142 ----------------------
 pkgs/top-level/all-packages.nix           |   2 -
 9 files changed, 205 insertions(+), 207 deletions(-)
 create mode 100644 pkgs/by-name/an/anystyle-cli/Gemfile
 create mode 100644 pkgs/by-name/an/anystyle-cli/Gemfile.lock
 create mode 100644 pkgs/by-name/an/anystyle-cli/gemset.nix
 create mode 100644 pkgs/by-name/an/anystyle-cli/package.nix
 delete mode 100644 pkgs/tools/misc/anystyle-cli/Gemfile
 delete mode 100644 pkgs/tools/misc/anystyle-cli/Gemfile.lock
 delete mode 100644 pkgs/tools/misc/anystyle-cli/default.nix
 delete mode 100644 pkgs/tools/misc/anystyle-cli/gemset.nix

diff --git a/pkgs/by-name/an/anystyle-cli/Gemfile b/pkgs/by-name/an/anystyle-cli/Gemfile
new file mode 100644
index 000000000000..c23297577072
--- /dev/null
+++ b/pkgs/by-name/an/anystyle-cli/Gemfile
@@ -0,0 +1,2 @@
+source 'https://rubygems.org'
+gem 'anystyle-cli'
diff --git a/pkgs/by-name/an/anystyle-cli/Gemfile.lock b/pkgs/by-name/an/anystyle-cli/Gemfile.lock
new file mode 100644
index 000000000000..8c43473100c0
--- /dev/null
+++ b/pkgs/by-name/an/anystyle-cli/Gemfile.lock
@@ -0,0 +1,36 @@
+GEM
+  remote: https://rubygems.org/
+  specs:
+    anystyle (1.5.0)
+      anystyle-data (~> 1.3)
+      bibtex-ruby (~> 6.0)
+      namae (~> 1.0)
+      wapiti (~> 2.1)
+    anystyle-cli (1.4.5)
+      anystyle (~> 1.4)
+      gli (~> 2.17)
+    anystyle-data (1.3.0)
+    bibtex-ruby (6.1.0)
+      latex-decode (~> 0.0)
+      racc (~> 1.7)
+    builder (3.3.0)
+    gli (2.22.2)
+      ostruct
+    latex-decode (0.4.0)
+    namae (1.2.0)
+      racc (~> 1.7)
+    ostruct (0.6.1)
+    racc (1.8.1)
+    rexml (3.4.1)
+    wapiti (2.1.0)
+      builder (~> 3.2)
+      rexml (~> 3.0)
+
+PLATFORMS
+  ruby
+
+DEPENDENCIES
+  anystyle-cli
+
+BUNDLED WITH
+   2.6.6
diff --git a/pkgs/by-name/an/anystyle-cli/gemset.nix b/pkgs/by-name/an/anystyle-cli/gemset.nix
new file mode 100644
index 000000000000..6a9160987ff7
--- /dev/null
+++ b/pkgs/by-name/an/anystyle-cli/gemset.nix
@@ -0,0 +1,142 @@
+{
+  anystyle = {
+    dependencies = [
+      "anystyle-data"
+      "bibtex-ruby"
+      "namae"
+      "wapiti"
+    ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1zapfmjxwqvj4bkjpk9xz86fca3gyqhrabr6ml48n1hn5l9hmc8m";
+      type = "gem";
+    };
+    version = "1.5.0";
+  };
+  anystyle-cli = {
+    dependencies = [
+      "anystyle"
+      "gli"
+    ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0l17frzdyahwz4525fx57jgz9pqfg4vr0b5an4c58i9khk8g7k0c";
+      type = "gem";
+    };
+    version = "1.4.5";
+  };
+  anystyle-data = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0l28mxgcfdbcrb4w0vn293spwxff9ahcmxfs5cws2yq0w5x656y4";
+      type = "gem";
+    };
+    version = "1.3.0";
+  };
+  bibtex-ruby = {
+    dependencies = [
+      "latex-decode"
+      "racc"
+    ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1ggx2j1gi46f1a6p45l1abk3nryfg1pj0cdlyrnilnqqpr1cfc96";
+      type = "gem";
+    };
+    version = "6.1.0";
+  };
+  builder = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0pw3r2lyagsxkm71bf44v5b74f7l9r7di22brbyji9fwz791hya9";
+      type = "gem";
+    };
+    version = "3.3.0";
+  };
+  gli = {
+    dependencies = [ "ostruct" ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1c2x5wh3d3mz8vg5bs7c5is0zvc56j6a2b4biv5z1w5hi1n8s3jq";
+      type = "gem";
+    };
+    version = "2.22.2";
+  };
+  latex-decode = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1y5xn3zwghpqr6lvs4s0mn5knms8zw3zk7jb58zkkiagb386nq72";
+      type = "gem";
+    };
+    version = "0.4.0";
+  };
+  namae = {
+    dependencies = [ "racc" ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "17fmp6p74ai2w984xayv3kz2nh44w81hqqvn4cfrim3g115wwh9m";
+      type = "gem";
+    };
+    version = "1.2.0";
+  };
+  ostruct = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "05xqijcf80sza5pnlp1c8whdaay8x5dc13214ngh790zrizgp8q9";
+      type = "gem";
+    };
+    version = "0.6.1";
+  };
+  racc = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0byn0c9nkahsl93y9ln5bysq4j31q8xkf2ws42swighxd4lnjzsa";
+      type = "gem";
+    };
+    version = "1.8.1";
+  };
+  rexml = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1jmbf6lf7pcyacpb939xjjpn1f84c3nw83dy3p1lwjx0l2ljfif7";
+      type = "gem";
+    };
+    version = "3.4.1";
+  };
+  wapiti = {
+    dependencies = [
+      "builder"
+      "rexml"
+    ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "19bh7nb05pbkix43i7alfg8pzcqid31q5q0g06x2my7gcj79nhad";
+      type = "gem";
+    };
+    version = "2.1.0";
+  };
+}
diff --git a/pkgs/by-name/an/anystyle-cli/package.nix b/pkgs/by-name/an/anystyle-cli/package.nix
new file mode 100644
index 000000000000..957b19eee4fa
--- /dev/null
+++ b/pkgs/by-name/an/anystyle-cli/package.nix
@@ -0,0 +1,25 @@
+{
+  lib,
+  bundlerEnv,
+  bundlerUpdateScript,
+  ruby,
+}:
+
+bundlerEnv {
+  pname = "anystyle-cli";
+  version = "1.4.5";
+
+  inherit ruby;
+  gemdir = ./.;
+
+  passthru.updateScript = bundlerUpdateScript "anystyle-cli";
+
+  meta = {
+    description = "Command line interface to the AnyStyle Parser and Finder";
+    homepage = "https://anystyle.io/";
+    license = [ lib.licenses.bsd2 ];
+    maintainers = [ lib.maintainers.shamilton ];
+    mainProgram = "anystyle-cli";
+    platforms = [ lib.platforms.unix ];
+  };
+}
diff --git a/pkgs/tools/misc/anystyle-cli/Gemfile b/pkgs/tools/misc/anystyle-cli/Gemfile
deleted file mode 100644
index c23297577072..000000000000
--- a/pkgs/tools/misc/anystyle-cli/Gemfile
+++ /dev/null
@@ -1,2 +0,0 @@
-source 'https://rubygems.org'
-gem 'anystyle-cli'
diff --git a/pkgs/tools/misc/anystyle-cli/Gemfile.lock b/pkgs/tools/misc/anystyle-cli/Gemfile.lock
deleted file mode 100644
index 8c43473100c0..000000000000
--- a/pkgs/tools/misc/anystyle-cli/Gemfile.lock
+++ /dev/null
@@ -1,36 +0,0 @@
-GEM
-  remote: https://rubygems.org/
-  specs:
-    anystyle (1.5.0)
-      anystyle-data (~> 1.3)
-      bibtex-ruby (~> 6.0)
-      namae (~> 1.0)
-      wapiti (~> 2.1)
-    anystyle-cli (1.4.5)
-      anystyle (~> 1.4)
-      gli (~> 2.17)
-    anystyle-data (1.3.0)
-    bibtex-ruby (6.1.0)
-      latex-decode (~> 0.0)
-      racc (~> 1.7)
-    builder (3.3.0)
-    gli (2.22.2)
-      ostruct
-    latex-decode (0.4.0)
-    namae (1.2.0)
-      racc (~> 1.7)
-    ostruct (0.6.1)
-    racc (1.8.1)
-    rexml (3.4.1)
-    wapiti (2.1.0)
-      builder (~> 3.2)
-      rexml (~> 3.0)
-
-PLATFORMS
-  ruby
-
-DEPENDENCIES
-  anystyle-cli
-
-BUNDLED WITH
-   2.6.6
diff --git a/pkgs/tools/misc/anystyle-cli/default.nix b/pkgs/tools/misc/anystyle-cli/default.nix
deleted file mode 100644
index 957b19eee4fa..000000000000
--- a/pkgs/tools/misc/anystyle-cli/default.nix
+++ /dev/null
@@ -1,25 +0,0 @@
-{
-  lib,
-  bundlerEnv,
-  bundlerUpdateScript,
-  ruby,
-}:
-
-bundlerEnv {
-  pname = "anystyle-cli";
-  version = "1.4.5";
-
-  inherit ruby;
-  gemdir = ./.;
-
-  passthru.updateScript = bundlerUpdateScript "anystyle-cli";
-
-  meta = {
-    description = "Command line interface to the AnyStyle Parser and Finder";
-    homepage = "https://anystyle.io/";
-    license = [ lib.licenses.bsd2 ];
-    maintainers = [ lib.maintainers.shamilton ];
-    mainProgram = "anystyle-cli";
-    platforms = [ lib.platforms.unix ];
-  };
-}
diff --git a/pkgs/tools/misc/anystyle-cli/gemset.nix b/pkgs/tools/misc/anystyle-cli/gemset.nix
deleted file mode 100644
index 6a9160987ff7..000000000000
--- a/pkgs/tools/misc/anystyle-cli/gemset.nix
+++ /dev/null
@@ -1,142 +0,0 @@
-{
-  anystyle = {
-    dependencies = [
-      "anystyle-data"
-      "bibtex-ruby"
-      "namae"
-      "wapiti"
-    ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "1zapfmjxwqvj4bkjpk9xz86fca3gyqhrabr6ml48n1hn5l9hmc8m";
-      type = "gem";
-    };
-    version = "1.5.0";
-  };
-  anystyle-cli = {
-    dependencies = [
-      "anystyle"
-      "gli"
-    ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0l17frzdyahwz4525fx57jgz9pqfg4vr0b5an4c58i9khk8g7k0c";
-      type = "gem";
-    };
-    version = "1.4.5";
-  };
-  anystyle-data = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0l28mxgcfdbcrb4w0vn293spwxff9ahcmxfs5cws2yq0w5x656y4";
-      type = "gem";
-    };
-    version = "1.3.0";
-  };
-  bibtex-ruby = {
-    dependencies = [
-      "latex-decode"
-      "racc"
-    ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "1ggx2j1gi46f1a6p45l1abk3nryfg1pj0cdlyrnilnqqpr1cfc96";
-      type = "gem";
-    };
-    version = "6.1.0";
-  };
-  builder = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0pw3r2lyagsxkm71bf44v5b74f7l9r7di22brbyji9fwz791hya9";
-      type = "gem";
-    };
-    version = "3.3.0";
-  };
-  gli = {
-    dependencies = [ "ostruct" ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "1c2x5wh3d3mz8vg5bs7c5is0zvc56j6a2b4biv5z1w5hi1n8s3jq";
-      type = "gem";
-    };
-    version = "2.22.2";
-  };
-  latex-decode = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "1y5xn3zwghpqr6lvs4s0mn5knms8zw3zk7jb58zkkiagb386nq72";
-      type = "gem";
-    };
-    version = "0.4.0";
-  };
-  namae = {
-    dependencies = [ "racc" ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "17fmp6p74ai2w984xayv3kz2nh44w81hqqvn4cfrim3g115wwh9m";
-      type = "gem";
-    };
-    version = "1.2.0";
-  };
-  ostruct = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "05xqijcf80sza5pnlp1c8whdaay8x5dc13214ngh790zrizgp8q9";
-      type = "gem";
-    };
-    version = "0.6.1";
-  };
-  racc = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0byn0c9nkahsl93y9ln5bysq4j31q8xkf2ws42swighxd4lnjzsa";
-      type = "gem";
-    };
-    version = "1.8.1";
-  };
-  rexml = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "1jmbf6lf7pcyacpb939xjjpn1f84c3nw83dy3p1lwjx0l2ljfif7";
-      type = "gem";
-    };
-    version = "3.4.1";
-  };
-  wapiti = {
-    dependencies = [
-      "builder"
-      "rexml"
-    ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "19bh7nb05pbkix43i7alfg8pzcqid31q5q0g06x2my7gcj79nhad";
-      type = "gem";
-    };
-    version = "2.1.0";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2e36985e85a0..8299299454db 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2524,8 +2524,6 @@ with pkgs;
 
   bmrsa = callPackage ../tools/security/bmrsa/11.nix { };
 
-  anystyle-cli = callPackage ../tools/misc/anystyle-cli { };
-
   bzip2 = callPackage ../tools/compression/bzip2 { };
 
   bzip2_1_1 = callPackage ../tools/compression/bzip2/1_1.nix { };
