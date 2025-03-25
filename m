From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] localized: Migrate ruby binaries from system tools
Date: Tue, 25 Mar 2025 20:18:43 +0000
Message-ID: <393191.patch.6886eb5d639d@nixpkgs.nixlore.dev>
In-Reply-To: <393191@nixpkgs.nixlore.dev>
References: <393191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393191/commits/6886eb5d639d630fe45d68e529d3b40aa18c005a
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Remove redundant definitions.
---
 pkgs/by-name/co/colorls/Gemfile            |  2 +
 pkgs/by-name/co/colorls/Gemfile.lock       | 27 +++++++
 pkgs/by-name/co/colorls/gemset.nix         | 84 ++++++++++++++++++++++
 pkgs/by-name/co/colorls/package.nix        | 28 ++++++++
 pkgs/by-name/hi/hiera-eyaml/Gemfile        |  3 +
 pkgs/by-name/hi/hiera-eyaml/Gemfile.lock   | 17 +++++
 pkgs/by-name/hi/hiera-eyaml/gemset.nix     | 34 +++++++++
 pkgs/by-name/hi/hiera-eyaml/package.nix    | 26 +++++++
 pkgs/by-name/pr/procodile/Gemfile          |  2 +
 pkgs/by-name/pr/procodile/Gemfile.lock     | 15 ++++
 pkgs/by-name/pr/procodile/gemset.nix       | 23 ++++++
 pkgs/by-name/pr/procodile/package.nix      | 25 +++++++
 pkgs/tools/system/colorls/Gemfile          |  2 -
 pkgs/tools/system/colorls/Gemfile.lock     | 27 -------
 pkgs/tools/system/colorls/default.nix      | 28 --------
 pkgs/tools/system/colorls/gemset.nix       | 84 ----------------------
 pkgs/tools/system/hiera-eyaml/Gemfile      |  3 -
 pkgs/tools/system/hiera-eyaml/Gemfile.lock | 17 -----
 pkgs/tools/system/hiera-eyaml/default.nix  | 26 -------
 pkgs/tools/system/hiera-eyaml/gemset.nix   | 34 ---------
 pkgs/tools/system/procodile/Gemfile        |  2 -
 pkgs/tools/system/procodile/Gemfile.lock   | 15 ----
 pkgs/tools/system/procodile/default.nix    | 25 -------
 pkgs/tools/system/procodile/gemset.nix     | 23 ------
 pkgs/top-level/all-packages.nix            |  6 --
 25 files changed, 286 insertions(+), 292 deletions(-)
 create mode 100644 pkgs/by-name/co/colorls/Gemfile
 create mode 100644 pkgs/by-name/co/colorls/Gemfile.lock
 create mode 100644 pkgs/by-name/co/colorls/gemset.nix
 create mode 100644 pkgs/by-name/co/colorls/package.nix
 create mode 100644 pkgs/by-name/hi/hiera-eyaml/Gemfile
 create mode 100644 pkgs/by-name/hi/hiera-eyaml/Gemfile.lock
 create mode 100644 pkgs/by-name/hi/hiera-eyaml/gemset.nix
 create mode 100644 pkgs/by-name/hi/hiera-eyaml/package.nix
 create mode 100644 pkgs/by-name/pr/procodile/Gemfile
 create mode 100644 pkgs/by-name/pr/procodile/Gemfile.lock
 create mode 100644 pkgs/by-name/pr/procodile/gemset.nix
 create mode 100644 pkgs/by-name/pr/procodile/package.nix
 delete mode 100644 pkgs/tools/system/colorls/Gemfile
 delete mode 100644 pkgs/tools/system/colorls/Gemfile.lock
 delete mode 100644 pkgs/tools/system/colorls/default.nix
 delete mode 100644 pkgs/tools/system/colorls/gemset.nix
 delete mode 100644 pkgs/tools/system/hiera-eyaml/Gemfile
 delete mode 100644 pkgs/tools/system/hiera-eyaml/Gemfile.lock
 delete mode 100644 pkgs/tools/system/hiera-eyaml/default.nix
 delete mode 100644 pkgs/tools/system/hiera-eyaml/gemset.nix
 delete mode 100644 pkgs/tools/system/procodile/Gemfile
 delete mode 100644 pkgs/tools/system/procodile/Gemfile.lock
 delete mode 100644 pkgs/tools/system/procodile/default.nix
 delete mode 100644 pkgs/tools/system/procodile/gemset.nix

diff --git a/pkgs/by-name/co/colorls/Gemfile b/pkgs/by-name/co/colorls/Gemfile
new file mode 100644
index 000000000000..0d41bd279ccb
--- /dev/null
+++ b/pkgs/by-name/co/colorls/Gemfile
@@ -0,0 +1,2 @@
+source 'https://rubygems.org'
+gem 'colorls'
diff --git a/pkgs/by-name/co/colorls/Gemfile.lock b/pkgs/by-name/co/colorls/Gemfile.lock
new file mode 100644
index 000000000000..11e48b76430e
--- /dev/null
+++ b/pkgs/by-name/co/colorls/Gemfile.lock
@@ -0,0 +1,27 @@
+GEM
+  remote: https://rubygems.org/
+  specs:
+    addressable (2.8.7)
+      public_suffix (>= 2.0.2, < 7.0)
+    clocale (0.0.4)
+    colorls (1.5.0)
+      addressable (~> 2.7)
+      clocale (~> 0)
+      filesize (~> 0)
+      manpages (~> 0)
+      rainbow (>= 2.2, < 4.0)
+      unicode-display_width (>= 1.7, < 3.0)
+    filesize (0.2.0)
+    manpages (0.6.1)
+    public_suffix (6.0.1)
+    rainbow (3.1.1)
+    unicode-display_width (2.6.0)
+
+PLATFORMS
+  ruby
+
+DEPENDENCIES
+  colorls
+
+BUNDLED WITH
+   2.5.22
diff --git a/pkgs/by-name/co/colorls/gemset.nix b/pkgs/by-name/co/colorls/gemset.nix
new file mode 100644
index 000000000000..4cfbfaea796e
--- /dev/null
+++ b/pkgs/by-name/co/colorls/gemset.nix
@@ -0,0 +1,84 @@
+{
+  addressable = {
+    dependencies = ["public_suffix"];
+    groups = ["default"];
+    platforms = [];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "0cl2qpvwiffym62z991ynks7imsm87qmgxf0yfsmlwzkgi9qcaa6";
+      type = "gem";
+    };
+    version = "2.8.7";
+  };
+  clocale = {
+    groups = ["default"];
+    platforms = [];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "065pb7hzmd6zndbln4ag94bjpw3hsm71jagsgiqskpxhgrbq03jz";
+      type = "gem";
+    };
+    version = "0.0.4";
+  };
+  colorls = {
+    dependencies = ["addressable" "clocale" "filesize" "manpages" "rainbow" "unicode-display_width"];
+    groups = ["default"];
+    platforms = [];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1w7zxzvcbr0nmg1fxqiadfh44a7y687bb6jrq82ql21gr2l3z4xh";
+      type = "gem";
+    };
+    version = "1.5.0";
+  };
+  filesize = {
+    groups = ["default"];
+    platforms = [];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "17p7rf1x7h3ivaznb4n4kmxnnzj25zaviryqgn2n12v2kmibhp8g";
+      type = "gem";
+    };
+    version = "0.2.0";
+  };
+  manpages = {
+    groups = ["default"];
+    platforms = [];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "11p6ilnfda6af15ks3xiz2pr0hkvdvadnk1xm4ahqlf84dld3fnd";
+      type = "gem";
+    };
+    version = "0.6.1";
+  };
+  public_suffix = {
+    groups = ["default"];
+    platforms = [];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "0vqcw3iwby3yc6avs1vb3gfd0vcp2v7q310665dvxfswmcf4xm31";
+      type = "gem";
+    };
+    version = "6.0.1";
+  };
+  rainbow = {
+    groups = ["default"];
+    platforms = [];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "0smwg4mii0fm38pyb5fddbmrdpifwv22zv3d3px2xx497am93503";
+      type = "gem";
+    };
+    version = "3.1.1";
+  };
+  unicode-display_width = {
+    groups = ["default"];
+    platforms = [];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "0nkz7fadlrdbkf37m0x7sw8bnz8r355q3vwcfb9f9md6pds9h9qj";
+      type = "gem";
+    };
+    version = "2.6.0";
+  };
+}
diff --git a/pkgs/by-name/co/colorls/package.nix b/pkgs/by-name/co/colorls/package.nix
new file mode 100644
index 000000000000..ff4677735bd2
--- /dev/null
+++ b/pkgs/by-name/co/colorls/package.nix
@@ -0,0 +1,28 @@
+{
+  lib,
+  bundlerApp,
+  ruby,
+  bundlerUpdateScript,
+}:
+
+bundlerApp {
+  pname = "colorls";
+
+  gemdir = ./.;
+  exes = [ "colorls" ];
+
+  passthru.updateScript = bundlerUpdateScript "colorls";
+
+  meta = with lib; {
+    description = "Prettified LS";
+    homepage = "https://github.com/athityakumar/colorls";
+    license = with licenses; mit;
+    maintainers = with maintainers; [
+      lukebfox
+      nicknovitski
+      cbley
+    ];
+    platforms = ruby.meta.platforms;
+    mainProgram = "colorls";
+  };
+}
diff --git a/pkgs/by-name/hi/hiera-eyaml/Gemfile b/pkgs/by-name/hi/hiera-eyaml/Gemfile
new file mode 100644
index 000000000000..2c2e8f27e403
--- /dev/null
+++ b/pkgs/by-name/hi/hiera-eyaml/Gemfile
@@ -0,0 +1,3 @@
+source 'https://rubygems.org'
+
+gem 'hiera-eyaml'
diff --git a/pkgs/by-name/hi/hiera-eyaml/Gemfile.lock b/pkgs/by-name/hi/hiera-eyaml/Gemfile.lock
new file mode 100644
index 000000000000..918df753a382
--- /dev/null
+++ b/pkgs/by-name/hi/hiera-eyaml/Gemfile.lock
@@ -0,0 +1,17 @@
+GEM
+  remote: https://rubygems.org/
+  specs:
+    hiera-eyaml (3.0.0)
+      highline (~> 1.6.19)
+      optimist
+    highline (1.6.21)
+    optimist (3.0.0)
+
+PLATFORMS
+  ruby
+
+DEPENDENCIES
+  hiera-eyaml
+
+BUNDLED WITH
+   2.1.4
diff --git a/pkgs/by-name/hi/hiera-eyaml/gemset.nix b/pkgs/by-name/hi/hiera-eyaml/gemset.nix
new file mode 100644
index 000000000000..605b14da800d
--- /dev/null
+++ b/pkgs/by-name/hi/hiera-eyaml/gemset.nix
@@ -0,0 +1,34 @@
+{
+  hiera-eyaml = {
+    dependencies = [
+      "highline"
+      "optimist"
+    ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "049rxnwyivqgyjl0sjg7cb2q44ic0wsml288caspd1ps8v31gl18";
+      type = "gem";
+    };
+    version = "3.0.0";
+  };
+  highline = {
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "06bml1fjsnrhd956wqq5k3w8cyd09rv1vixdpa3zzkl6xs72jdn1";
+      type = "gem";
+    };
+    version = "1.6.21";
+  };
+  optimist = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "05jxrp3nbn5iilc1k7ir90mfnwc5abc9h78s5rpm3qafwqxvcj4j";
+      type = "gem";
+    };
+    version = "3.0.0";
+  };
+}
diff --git a/pkgs/by-name/hi/hiera-eyaml/package.nix b/pkgs/by-name/hi/hiera-eyaml/package.nix
new file mode 100644
index 000000000000..8c19af264fa9
--- /dev/null
+++ b/pkgs/by-name/hi/hiera-eyaml/package.nix
@@ -0,0 +1,26 @@
+{
+  lib,
+  bundlerEnv,
+  ruby,
+  bundlerUpdateScript,
+}:
+
+bundlerEnv {
+  inherit ruby;
+  pname = "hiera-eyaml";
+  gemdir = ./.;
+
+  passthru.updateScript = bundlerUpdateScript "hiera-eyaml";
+
+  meta = with lib; {
+    description = "Per-value asymmetric encryption of sensitive data for Hiera";
+    homepage = "https://github.com/TomPoulton/hiera-eyaml";
+    license = licenses.mit;
+    maintainers = with maintainers; [
+      benley
+      nicknovitski
+    ];
+    platforms = platforms.unix;
+    mainProgram = "eyaml";
+  };
+}
diff --git a/pkgs/by-name/pr/procodile/Gemfile b/pkgs/by-name/pr/procodile/Gemfile
new file mode 100644
index 000000000000..77e4bb430e96
--- /dev/null
+++ b/pkgs/by-name/pr/procodile/Gemfile
@@ -0,0 +1,2 @@
+source 'https://rubygems.org'
+gem 'procodile'
diff --git a/pkgs/by-name/pr/procodile/Gemfile.lock b/pkgs/by-name/pr/procodile/Gemfile.lock
new file mode 100644
index 000000000000..f53a07d6657c
--- /dev/null
+++ b/pkgs/by-name/pr/procodile/Gemfile.lock
@@ -0,0 +1,15 @@
+GEM
+  remote: https://rubygems.org/
+  specs:
+    json (2.2.0)
+    procodile (1.0.23)
+      json
+
+PLATFORMS
+  ruby
+
+DEPENDENCIES
+  procodile
+
+BUNDLED WITH
+   2.1.4
diff --git a/pkgs/by-name/pr/procodile/gemset.nix b/pkgs/by-name/pr/procodile/gemset.nix
new file mode 100644
index 000000000000..bfb2a2d6a5bc
--- /dev/null
+++ b/pkgs/by-name/pr/procodile/gemset.nix
@@ -0,0 +1,23 @@
+{
+  json = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0sx97bm9by389rbzv8r1f43h06xcz8vwi3h5jv074gvparql7lcx";
+      type = "gem";
+    };
+    version = "2.2.0";
+  };
+  procodile = {
+    dependencies = [ "json" ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "025pbr1kah7cgs527n5q56m5agaa2smzac4rpmpk619xg4r1rdhs";
+      type = "gem";
+    };
+    version = "1.0.23";
+  };
+}
diff --git a/pkgs/by-name/pr/procodile/package.nix b/pkgs/by-name/pr/procodile/package.nix
new file mode 100644
index 000000000000..45a17384e6db
--- /dev/null
+++ b/pkgs/by-name/pr/procodile/package.nix
@@ -0,0 +1,25 @@
+{
+  lib,
+  bundlerApp,
+  bundlerUpdateScript,
+}:
+
+bundlerApp {
+  pname = "procodile";
+  gemdir = ./.;
+  exes = [ "procodile" ];
+
+  passthru.updateScript = bundlerUpdateScript "procodile";
+
+  meta = with lib; {
+    description = "Run processes in the background (and foreground) on Mac & Linux from a Procfile (for production and/or development environments)";
+    homepage = "https://github.com/adamcooke/procodile";
+    license = with licenses; mit;
+    maintainers = with maintainers; [
+      manveru
+      nicknovitski
+    ];
+    platforms = platforms.unix;
+    mainProgram = "procodile";
+  };
+}
diff --git a/pkgs/tools/system/colorls/Gemfile b/pkgs/tools/system/colorls/Gemfile
deleted file mode 100644
index 0d41bd279ccb..000000000000
--- a/pkgs/tools/system/colorls/Gemfile
+++ /dev/null
@@ -1,2 +0,0 @@
-source 'https://rubygems.org'
-gem 'colorls'
diff --git a/pkgs/tools/system/colorls/Gemfile.lock b/pkgs/tools/system/colorls/Gemfile.lock
deleted file mode 100644
index 11e48b76430e..000000000000
--- a/pkgs/tools/system/colorls/Gemfile.lock
+++ /dev/null
@@ -1,27 +0,0 @@
-GEM
-  remote: https://rubygems.org/
-  specs:
-    addressable (2.8.7)
-      public_suffix (>= 2.0.2, < 7.0)
-    clocale (0.0.4)
-    colorls (1.5.0)
-      addressable (~> 2.7)
-      clocale (~> 0)
-      filesize (~> 0)
-      manpages (~> 0)
-      rainbow (>= 2.2, < 4.0)
-      unicode-display_width (>= 1.7, < 3.0)
-    filesize (0.2.0)
-    manpages (0.6.1)
-    public_suffix (6.0.1)
-    rainbow (3.1.1)
-    unicode-display_width (2.6.0)
-
-PLATFORMS
-  ruby
-
-DEPENDENCIES
-  colorls
-
-BUNDLED WITH
-   2.5.22
diff --git a/pkgs/tools/system/colorls/default.nix b/pkgs/tools/system/colorls/default.nix
deleted file mode 100644
index ff4677735bd2..000000000000
--- a/pkgs/tools/system/colorls/default.nix
+++ /dev/null
@@ -1,28 +0,0 @@
-{
-  lib,
-  bundlerApp,
-  ruby,
-  bundlerUpdateScript,
-}:
-
-bundlerApp {
-  pname = "colorls";
-
-  gemdir = ./.;
-  exes = [ "colorls" ];
-
-  passthru.updateScript = bundlerUpdateScript "colorls";
-
-  meta = with lib; {
-    description = "Prettified LS";
-    homepage = "https://github.com/athityakumar/colorls";
-    license = with licenses; mit;
-    maintainers = with maintainers; [
-      lukebfox
-      nicknovitski
-      cbley
-    ];
-    platforms = ruby.meta.platforms;
-    mainProgram = "colorls";
-  };
-}
diff --git a/pkgs/tools/system/colorls/gemset.nix b/pkgs/tools/system/colorls/gemset.nix
deleted file mode 100644
index 4cfbfaea796e..000000000000
--- a/pkgs/tools/system/colorls/gemset.nix
+++ /dev/null
@@ -1,84 +0,0 @@
-{
-  addressable = {
-    dependencies = ["public_suffix"];
-    groups = ["default"];
-    platforms = [];
-    source = {
-      remotes = ["https://rubygems.org"];
-      sha256 = "0cl2qpvwiffym62z991ynks7imsm87qmgxf0yfsmlwzkgi9qcaa6";
-      type = "gem";
-    };
-    version = "2.8.7";
-  };
-  clocale = {
-    groups = ["default"];
-    platforms = [];
-    source = {
-      remotes = ["https://rubygems.org"];
-      sha256 = "065pb7hzmd6zndbln4ag94bjpw3hsm71jagsgiqskpxhgrbq03jz";
-      type = "gem";
-    };
-    version = "0.0.4";
-  };
-  colorls = {
-    dependencies = ["addressable" "clocale" "filesize" "manpages" "rainbow" "unicode-display_width"];
-    groups = ["default"];
-    platforms = [];
-    source = {
-      remotes = ["https://rubygems.org"];
-      sha256 = "1w7zxzvcbr0nmg1fxqiadfh44a7y687bb6jrq82ql21gr2l3z4xh";
-      type = "gem";
-    };
-    version = "1.5.0";
-  };
-  filesize = {
-    groups = ["default"];
-    platforms = [];
-    source = {
-      remotes = ["https://rubygems.org"];
-      sha256 = "17p7rf1x7h3ivaznb4n4kmxnnzj25zaviryqgn2n12v2kmibhp8g";
-      type = "gem";
-    };
-    version = "0.2.0";
-  };
-  manpages = {
-    groups = ["default"];
-    platforms = [];
-    source = {
-      remotes = ["https://rubygems.org"];
-      sha256 = "11p6ilnfda6af15ks3xiz2pr0hkvdvadnk1xm4ahqlf84dld3fnd";
-      type = "gem";
-    };
-    version = "0.6.1";
-  };
-  public_suffix = {
-    groups = ["default"];
-    platforms = [];
-    source = {
-      remotes = ["https://rubygems.org"];
-      sha256 = "0vqcw3iwby3yc6avs1vb3gfd0vcp2v7q310665dvxfswmcf4xm31";
-      type = "gem";
-    };
-    version = "6.0.1";
-  };
-  rainbow = {
-    groups = ["default"];
-    platforms = [];
-    source = {
-      remotes = ["https://rubygems.org"];
-      sha256 = "0smwg4mii0fm38pyb5fddbmrdpifwv22zv3d3px2xx497am93503";
-      type = "gem";
-    };
-    version = "3.1.1";
-  };
-  unicode-display_width = {
-    groups = ["default"];
-    platforms = [];
-    source = {
-      remotes = ["https://rubygems.org"];
-      sha256 = "0nkz7fadlrdbkf37m0x7sw8bnz8r355q3vwcfb9f9md6pds9h9qj";
-      type = "gem";
-    };
-    version = "2.6.0";
-  };
-}
diff --git a/pkgs/tools/system/hiera-eyaml/Gemfile b/pkgs/tools/system/hiera-eyaml/Gemfile
deleted file mode 100644
index 2c2e8f27e403..000000000000
--- a/pkgs/tools/system/hiera-eyaml/Gemfile
+++ /dev/null
@@ -1,3 +0,0 @@
-source 'https://rubygems.org'
-
-gem 'hiera-eyaml'
diff --git a/pkgs/tools/system/hiera-eyaml/Gemfile.lock b/pkgs/tools/system/hiera-eyaml/Gemfile.lock
deleted file mode 100644
index 918df753a382..000000000000
--- a/pkgs/tools/system/hiera-eyaml/Gemfile.lock
+++ /dev/null
@@ -1,17 +0,0 @@
-GEM
-  remote: https://rubygems.org/
-  specs:
-    hiera-eyaml (3.0.0)
-      highline (~> 1.6.19)
-      optimist
-    highline (1.6.21)
-    optimist (3.0.0)
-
-PLATFORMS
-  ruby
-
-DEPENDENCIES
-  hiera-eyaml
-
-BUNDLED WITH
-   2.1.4
diff --git a/pkgs/tools/system/hiera-eyaml/default.nix b/pkgs/tools/system/hiera-eyaml/default.nix
deleted file mode 100644
index 8c19af264fa9..000000000000
--- a/pkgs/tools/system/hiera-eyaml/default.nix
+++ /dev/null
@@ -1,26 +0,0 @@
-{
-  lib,
-  bundlerEnv,
-  ruby,
-  bundlerUpdateScript,
-}:
-
-bundlerEnv {
-  inherit ruby;
-  pname = "hiera-eyaml";
-  gemdir = ./.;
-
-  passthru.updateScript = bundlerUpdateScript "hiera-eyaml";
-
-  meta = with lib; {
-    description = "Per-value asymmetric encryption of sensitive data for Hiera";
-    homepage = "https://github.com/TomPoulton/hiera-eyaml";
-    license = licenses.mit;
-    maintainers = with maintainers; [
-      benley
-      nicknovitski
-    ];
-    platforms = platforms.unix;
-    mainProgram = "eyaml";
-  };
-}
diff --git a/pkgs/tools/system/hiera-eyaml/gemset.nix b/pkgs/tools/system/hiera-eyaml/gemset.nix
deleted file mode 100644
index 605b14da800d..000000000000
--- a/pkgs/tools/system/hiera-eyaml/gemset.nix
+++ /dev/null
@@ -1,34 +0,0 @@
-{
-  hiera-eyaml = {
-    dependencies = [
-      "highline"
-      "optimist"
-    ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "049rxnwyivqgyjl0sjg7cb2q44ic0wsml288caspd1ps8v31gl18";
-      type = "gem";
-    };
-    version = "3.0.0";
-  };
-  highline = {
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "06bml1fjsnrhd956wqq5k3w8cyd09rv1vixdpa3zzkl6xs72jdn1";
-      type = "gem";
-    };
-    version = "1.6.21";
-  };
-  optimist = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "05jxrp3nbn5iilc1k7ir90mfnwc5abc9h78s5rpm3qafwqxvcj4j";
-      type = "gem";
-    };
-    version = "3.0.0";
-  };
-}
diff --git a/pkgs/tools/system/procodile/Gemfile b/pkgs/tools/system/procodile/Gemfile
deleted file mode 100644
index 77e4bb430e96..000000000000
--- a/pkgs/tools/system/procodile/Gemfile
+++ /dev/null
@@ -1,2 +0,0 @@
-source 'https://rubygems.org'
-gem 'procodile'
diff --git a/pkgs/tools/system/procodile/Gemfile.lock b/pkgs/tools/system/procodile/Gemfile.lock
deleted file mode 100644
index f53a07d6657c..000000000000
--- a/pkgs/tools/system/procodile/Gemfile.lock
+++ /dev/null
@@ -1,15 +0,0 @@
-GEM
-  remote: https://rubygems.org/
-  specs:
-    json (2.2.0)
-    procodile (1.0.23)
-      json
-
-PLATFORMS
-  ruby
-
-DEPENDENCIES
-  procodile
-
-BUNDLED WITH
-   2.1.4
diff --git a/pkgs/tools/system/procodile/default.nix b/pkgs/tools/system/procodile/default.nix
deleted file mode 100644
index 45a17384e6db..000000000000
--- a/pkgs/tools/system/procodile/default.nix
+++ /dev/null
@@ -1,25 +0,0 @@
-{
-  lib,
-  bundlerApp,
-  bundlerUpdateScript,
-}:
-
-bundlerApp {
-  pname = "procodile";
-  gemdir = ./.;
-  exes = [ "procodile" ];
-
-  passthru.updateScript = bundlerUpdateScript "procodile";
-
-  meta = with lib; {
-    description = "Run processes in the background (and foreground) on Mac & Linux from a Procfile (for production and/or development environments)";
-    homepage = "https://github.com/adamcooke/procodile";
-    license = with licenses; mit;
-    maintainers = with maintainers; [
-      manveru
-      nicknovitski
-    ];
-    platforms = platforms.unix;
-    mainProgram = "procodile";
-  };
-}
diff --git a/pkgs/tools/system/procodile/gemset.nix b/pkgs/tools/system/procodile/gemset.nix
deleted file mode 100644
index bfb2a2d6a5bc..000000000000
--- a/pkgs/tools/system/procodile/gemset.nix
+++ /dev/null
@@ -1,23 +0,0 @@
-{
-  json = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0sx97bm9by389rbzv8r1f43h06xcz8vwi3h5jv074gvparql7lcx";
-      type = "gem";
-    };
-    version = "2.2.0";
-  };
-  procodile = {
-    dependencies = [ "json" ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "025pbr1kah7cgs527n5q56m5agaa2smzac4rpmpk619xg4r1rdhs";
-      type = "gem";
-    };
-    version = "1.0.23";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b4402029d4d5..e37e58d6086c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2058,8 +2058,6 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) Foundation AddressBook;
   };
 
-  colorls = callPackage ../tools/system/colorls { };
-
   coloursum = callPackage ../tools/text/coloursum {
     inherit (darwin.apple_sdk.frameworks) Security;
   };
@@ -3509,8 +3507,6 @@ with pkgs;
     buildGoModule = buildGo123Module;
   };
 
-  hiera-eyaml = callPackage ../tools/system/hiera-eyaml { };
-
   hobbits = libsForQt5.callPackage ../tools/graphics/hobbits { };
 
   highlight = callPackage ../tools/text/highlight {
@@ -7919,8 +7915,6 @@ with pkgs;
 
   premake = premake4;
 
-  procodile = callPackage ../tools/system/procodile { };
-
   pry = callPackage ../development/tools/pry { };
 
   pycritty = with python3Packages; toPythonApplication pycritty;
