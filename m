From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 33/35] ronn: move to by-name
Date: Thu, 25 Jul 2024 20:40:10 +0000
Message-ID: <329997.patch.3a7201a0f6fc@nixpkgs.nixlore.dev>
In-Reply-To: <329997@nixpkgs.nixlore.dev>
References: <329997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329997/commits/3a7201a0f6fc78276f570dd0ba8c5008b00294b0
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ro/ronn/Gemfile                  |  3 +
 pkgs/by-name/ro/ronn/Gemfile.lock             | 28 ++++++
 pkgs/by-name/ro/ronn/gemset.nix               | 86 +++++++++++++++++++
 pkgs/by-name/ro/ronn/package.nix              | 40 +++++++++
 .../ro/ronn/test-reproducible-html.nix        | 30 +++++++
 pkgs/development/tools/ronn/Gemfile           |  3 -
 pkgs/development/tools/ronn/Gemfile.lock      | 28 ------
 pkgs/development/tools/ronn/default.nix       | 40 ---------
 pkgs/development/tools/ronn/gemset.nix        | 86 -------------------
 .../tools/ronn/test-reproducible-html.nix     | 30 -------
 pkgs/top-level/all-packages.nix               |  2 -
 11 files changed, 187 insertions(+), 189 deletions(-)
 create mode 100644 pkgs/by-name/ro/ronn/Gemfile
 create mode 100644 pkgs/by-name/ro/ronn/Gemfile.lock
 create mode 100644 pkgs/by-name/ro/ronn/gemset.nix
 create mode 100644 pkgs/by-name/ro/ronn/package.nix
 create mode 100644 pkgs/by-name/ro/ronn/test-reproducible-html.nix
 delete mode 100644 pkgs/development/tools/ronn/Gemfile
 delete mode 100644 pkgs/development/tools/ronn/Gemfile.lock
 delete mode 100644 pkgs/development/tools/ronn/default.nix
 delete mode 100644 pkgs/development/tools/ronn/gemset.nix
 delete mode 100644 pkgs/development/tools/ronn/test-reproducible-html.nix

diff --git a/pkgs/by-name/ro/ronn/Gemfile b/pkgs/by-name/ro/ronn/Gemfile
new file mode 100644
index 000000000000..0643ca6ddfdf
--- /dev/null
+++ b/pkgs/by-name/ro/ronn/Gemfile
@@ -0,0 +1,3 @@
+source "https://rubygems.org"
+
+gem "ronn-ng"
diff --git a/pkgs/by-name/ro/ronn/Gemfile.lock b/pkgs/by-name/ro/ronn/Gemfile.lock
new file mode 100644
index 000000000000..c0366bb17338
--- /dev/null
+++ b/pkgs/by-name/ro/ronn/Gemfile.lock
@@ -0,0 +1,28 @@
+GEM
+  remote: https://rubygems.org/
+  specs:
+    kramdown (2.4.0)
+      rexml
+    kramdown-parser-gfm (1.1.0)
+      kramdown (~> 2.0)
+    mini_portile2 (2.8.5)
+    mustache (1.1.1)
+    nokogiri (1.16.0)
+      mini_portile2 (~> 2.8.2)
+      racc (~> 1.4)
+    racc (1.7.3)
+    rexml (3.2.6)
+    ronn-ng (0.10.1)
+      kramdown (~> 2, >= 2.1)
+      kramdown-parser-gfm (~> 1, >= 1.0.1)
+      mustache (~> 1)
+      nokogiri (~> 1, >= 1.14.3)
+
+PLATFORMS
+  ruby
+
+DEPENDENCIES
+  ronn-ng
+
+BUNDLED WITH
+   2.5.3
diff --git a/pkgs/by-name/ro/ronn/gemset.nix b/pkgs/by-name/ro/ronn/gemset.nix
new file mode 100644
index 000000000000..0a65000304be
--- /dev/null
+++ b/pkgs/by-name/ro/ronn/gemset.nix
@@ -0,0 +1,86 @@
+{
+  kramdown = {
+    dependencies = ["rexml"];
+    groups = ["default"];
+    platforms = [];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1ic14hdcqxn821dvzki99zhmcy130yhv5fqfffkcf87asv5mnbmn";
+      type = "gem";
+    };
+    version = "2.4.0";
+  };
+  kramdown-parser-gfm = {
+    dependencies = ["kramdown"];
+    groups = ["default"];
+    platforms = [];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "0a8pb3v951f4x7h968rqfsa19c8arz21zw1vaj42jza22rap8fgv";
+      type = "gem";
+    };
+    version = "1.1.0";
+  };
+  mini_portile2 = {
+    groups = ["default"];
+    platforms = [];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1kl9c3kdchjabrihdqfmcplk3lq4cw1rr9f378y6q22qwy5dndvs";
+      type = "gem";
+    };
+    version = "2.8.5";
+  };
+  mustache = {
+    groups = ["default"];
+    platforms = [];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1l0p4wx15mi3wnamfv92ipkia4nsx8qi132c6g51jfdma3fiz2ch";
+      type = "gem";
+    };
+    version = "1.1.1";
+  };
+  nokogiri = {
+    dependencies = ["mini_portile2" "racc"];
+    groups = ["default"];
+    platforms = [];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1l8b0i24h4irivyhwy9xmkjbggw86cxkzkiqdqg0jpcp9qc8h4rl";
+      type = "gem";
+    };
+    version = "1.16.0";
+  };
+  racc = {
+    groups = ["default"];
+    platforms = [];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "01b9662zd2x9bp4rdjfid07h09zxj7kvn7f5fghbqhzc625ap1dp";
+      type = "gem";
+    };
+    version = "1.7.3";
+  };
+  rexml = {
+    groups = ["default"];
+    platforms = [];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "05i8518ay14kjbma550mv0jm8a6di8yp5phzrd8rj44z9qnrlrp0";
+      type = "gem";
+    };
+    version = "3.2.6";
+  };
+  ronn-ng = {
+    dependencies = ["kramdown" "kramdown-parser-gfm" "mustache" "nokogiri"];
+    groups = ["default"];
+    platforms = [];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1h2y2v3wkl5c710wfanqwxlxi74l1ssva8yrzsg8iypvq22h3ssf";
+      type = "gem";
+    };
+    version = "0.10.1";
+  };
+}
diff --git a/pkgs/by-name/ro/ronn/package.nix b/pkgs/by-name/ro/ronn/package.nix
new file mode 100644
index 000000000000..3e0d49271177
--- /dev/null
+++ b/pkgs/by-name/ro/ronn/package.nix
@@ -0,0 +1,40 @@
+{ stdenv, lib, bundlerEnv, bundlerUpdateScript, makeWrapper, groff, callPackage }:
+
+stdenv.mkDerivation rec {
+  pname = "ronn";
+  version = env.gems.ronn-ng.version;
+
+  env = bundlerEnv {
+    name = "ronn-gems";
+    gemdir = ./.;
+  };
+
+  dontUnpack = true;
+
+  nativeBuildInputs = [
+    makeWrapper
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin
+    makeWrapper ${env}/bin/ronn $out/bin/ronn \
+      --set PATH ${groff}/bin
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = bundlerUpdateScript "ronn";
+
+  passthru.tests.reproducible-html-manpage = callPackage ./test-reproducible-html.nix { };
+
+  meta = with lib; {
+    description = "markdown-based tool for building manpages";
+    mainProgram = "ronn";
+    homepage = "https://github.com/apjanke/ronn-ng";
+    license = licenses.mit;
+    maintainers = with maintainers; [ zimbatm nicknovitski ];
+    platforms = env.ruby.meta.platforms;
+  };
+}
diff --git a/pkgs/by-name/ro/ronn/test-reproducible-html.nix b/pkgs/by-name/ro/ronn/test-reproducible-html.nix
new file mode 100644
index 000000000000..6bc9d6cdbf9f
--- /dev/null
+++ b/pkgs/by-name/ro/ronn/test-reproducible-html.nix
@@ -0,0 +1,30 @@
+{ runCommand
+, diffutils
+, ronn
+}:
+runCommand "ronn-test-reproducible-html" { } ''
+  set -euo pipefail
+
+  cat > aprog.1.ronn << EOF
+  aprog
+  =====
+
+  ## AUTHORS
+
+  Vincent Haupert <veehaitch@users.noreply.github.com>
+  EOF
+
+  # We have to repeat the manpage generation a few times to be confident
+  # it is in fact reproducible.
+  for i in {1..20}; do
+    ${ronn}/bin/ronn --html --pipe aprog.1.ronn > aprog.1.html-1
+    ${ronn}/bin/ronn --html --pipe aprog.1.ronn > aprog.1.html-2
+
+    ${diffutils}/bin/diff -q aprog.1.html-1 aprog.1.html-2 \
+      || (printf 'The HTML manpage is not reproducible (round %d)' "$i" && exit 1)
+  done
+
+  echo 'The HTML manpage appears reproducible'
+
+  mkdir $out
+''
diff --git a/pkgs/development/tools/ronn/Gemfile b/pkgs/development/tools/ronn/Gemfile
deleted file mode 100644
index 0643ca6ddfdf..000000000000
--- a/pkgs/development/tools/ronn/Gemfile
+++ /dev/null
@@ -1,3 +0,0 @@
-source "https://rubygems.org"
-
-gem "ronn-ng"
diff --git a/pkgs/development/tools/ronn/Gemfile.lock b/pkgs/development/tools/ronn/Gemfile.lock
deleted file mode 100644
index c0366bb17338..000000000000
--- a/pkgs/development/tools/ronn/Gemfile.lock
+++ /dev/null
@@ -1,28 +0,0 @@
-GEM
-  remote: https://rubygems.org/
-  specs:
-    kramdown (2.4.0)
-      rexml
-    kramdown-parser-gfm (1.1.0)
-      kramdown (~> 2.0)
-    mini_portile2 (2.8.5)
-    mustache (1.1.1)
-    nokogiri (1.16.0)
-      mini_portile2 (~> 2.8.2)
-      racc (~> 1.4)
-    racc (1.7.3)
-    rexml (3.2.6)
-    ronn-ng (0.10.1)
-      kramdown (~> 2, >= 2.1)
-      kramdown-parser-gfm (~> 1, >= 1.0.1)
-      mustache (~> 1)
-      nokogiri (~> 1, >= 1.14.3)
-
-PLATFORMS
-  ruby
-
-DEPENDENCIES
-  ronn-ng
-
-BUNDLED WITH
-   2.5.3
diff --git a/pkgs/development/tools/ronn/default.nix b/pkgs/development/tools/ronn/default.nix
deleted file mode 100644
index 3e0d49271177..000000000000
--- a/pkgs/development/tools/ronn/default.nix
+++ /dev/null
@@ -1,40 +0,0 @@
-{ stdenv, lib, bundlerEnv, bundlerUpdateScript, makeWrapper, groff, callPackage }:
-
-stdenv.mkDerivation rec {
-  pname = "ronn";
-  version = env.gems.ronn-ng.version;
-
-  env = bundlerEnv {
-    name = "ronn-gems";
-    gemdir = ./.;
-  };
-
-  dontUnpack = true;
-
-  nativeBuildInputs = [
-    makeWrapper
-  ];
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/bin
-    makeWrapper ${env}/bin/ronn $out/bin/ronn \
-      --set PATH ${groff}/bin
-
-    runHook postInstall
-  '';
-
-  passthru.updateScript = bundlerUpdateScript "ronn";
-
-  passthru.tests.reproducible-html-manpage = callPackage ./test-reproducible-html.nix { };
-
-  meta = with lib; {
-    description = "markdown-based tool for building manpages";
-    mainProgram = "ronn";
-    homepage = "https://github.com/apjanke/ronn-ng";
-    license = licenses.mit;
-    maintainers = with maintainers; [ zimbatm nicknovitski ];
-    platforms = env.ruby.meta.platforms;
-  };
-}
diff --git a/pkgs/development/tools/ronn/gemset.nix b/pkgs/development/tools/ronn/gemset.nix
deleted file mode 100644
index 0a65000304be..000000000000
--- a/pkgs/development/tools/ronn/gemset.nix
+++ /dev/null
@@ -1,86 +0,0 @@
-{
-  kramdown = {
-    dependencies = ["rexml"];
-    groups = ["default"];
-    platforms = [];
-    source = {
-      remotes = ["https://rubygems.org"];
-      sha256 = "1ic14hdcqxn821dvzki99zhmcy130yhv5fqfffkcf87asv5mnbmn";
-      type = "gem";
-    };
-    version = "2.4.0";
-  };
-  kramdown-parser-gfm = {
-    dependencies = ["kramdown"];
-    groups = ["default"];
-    platforms = [];
-    source = {
-      remotes = ["https://rubygems.org"];
-      sha256 = "0a8pb3v951f4x7h968rqfsa19c8arz21zw1vaj42jza22rap8fgv";
-      type = "gem";
-    };
-    version = "1.1.0";
-  };
-  mini_portile2 = {
-    groups = ["default"];
-    platforms = [];
-    source = {
-      remotes = ["https://rubygems.org"];
-      sha256 = "1kl9c3kdchjabrihdqfmcplk3lq4cw1rr9f378y6q22qwy5dndvs";
-      type = "gem";
-    };
-    version = "2.8.5";
-  };
-  mustache = {
-    groups = ["default"];
-    platforms = [];
-    source = {
-      remotes = ["https://rubygems.org"];
-      sha256 = "1l0p4wx15mi3wnamfv92ipkia4nsx8qi132c6g51jfdma3fiz2ch";
-      type = "gem";
-    };
-    version = "1.1.1";
-  };
-  nokogiri = {
-    dependencies = ["mini_portile2" "racc"];
-    groups = ["default"];
-    platforms = [];
-    source = {
-      remotes = ["https://rubygems.org"];
-      sha256 = "1l8b0i24h4irivyhwy9xmkjbggw86cxkzkiqdqg0jpcp9qc8h4rl";
-      type = "gem";
-    };
-    version = "1.16.0";
-  };
-  racc = {
-    groups = ["default"];
-    platforms = [];
-    source = {
-      remotes = ["https://rubygems.org"];
-      sha256 = "01b9662zd2x9bp4rdjfid07h09zxj7kvn7f5fghbqhzc625ap1dp";
-      type = "gem";
-    };
-    version = "1.7.3";
-  };
-  rexml = {
-    groups = ["default"];
-    platforms = [];
-    source = {
-      remotes = ["https://rubygems.org"];
-      sha256 = "05i8518ay14kjbma550mv0jm8a6di8yp5phzrd8rj44z9qnrlrp0";
-      type = "gem";
-    };
-    version = "3.2.6";
-  };
-  ronn-ng = {
-    dependencies = ["kramdown" "kramdown-parser-gfm" "mustache" "nokogiri"];
-    groups = ["default"];
-    platforms = [];
-    source = {
-      remotes = ["https://rubygems.org"];
-      sha256 = "1h2y2v3wkl5c710wfanqwxlxi74l1ssva8yrzsg8iypvq22h3ssf";
-      type = "gem";
-    };
-    version = "0.10.1";
-  };
-}
diff --git a/pkgs/development/tools/ronn/test-reproducible-html.nix b/pkgs/development/tools/ronn/test-reproducible-html.nix
deleted file mode 100644
index 6bc9d6cdbf9f..000000000000
--- a/pkgs/development/tools/ronn/test-reproducible-html.nix
+++ /dev/null
@@ -1,30 +0,0 @@
-{ runCommand
-, diffutils
-, ronn
-}:
-runCommand "ronn-test-reproducible-html" { } ''
-  set -euo pipefail
-
-  cat > aprog.1.ronn << EOF
-  aprog
-  =====
-
-  ## AUTHORS
-
-  Vincent Haupert <veehaitch@users.noreply.github.com>
-  EOF
-
-  # We have to repeat the manpage generation a few times to be confident
-  # it is in fact reproducible.
-  for i in {1..20}; do
-    ${ronn}/bin/ronn --html --pipe aprog.1.ronn > aprog.1.html-1
-    ${ronn}/bin/ronn --html --pipe aprog.1.ronn > aprog.1.html-2
-
-    ${diffutils}/bin/diff -q aprog.1.html-1 aprog.1.html-2 \
-      || (printf 'The HTML manpage is not reproducible (round %d)' "$i" && exit 1)
-  done
-
-  echo 'The HTML manpage appears reproducible'
-
-  mkdir $out
-''
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b9c935753dfe..85ad47e9d2c4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -23784,8 +23784,6 @@ with pkgs;
 
   round = callPackage ../applications/graphics/round { };
 
-  ronn = callPackage ../development/tools/ronn { };
-
   router = callPackage ../servers/http/router { };
 
   rover = callPackage ../development/tools/rover { };
