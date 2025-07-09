From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] iruby: migrate to by-name
Date: Wed, 09 Jul 2025 18:23:46 +0000
Message-ID: <423857.patch.04630b0c0f95@nixpkgs.nixlore.dev>
In-Reply-To: <423857@nixpkgs.nixlore.dev>
References: <423857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423857/commits/04630b0c0f959a83cd4292d5e6e4e5429669b135
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/jupyter-kernels/iruby/Gemfile     |   2 -
 .../jupyter-kernels/iruby/Gemfile.lock        |  35 -----
 .../editors/jupyter-kernels/iruby/default.nix |  46 ------
 .../editors/jupyter-kernels/iruby/gemset.nix  | 135 ------------------
 .../editors/jupyter-kernels/iruby/update.sh   |  18 ---
 pkgs/by-name/ir/iruby/Gemfile                 |   2 +
 pkgs/by-name/ir/iruby/Gemfile.lock            |  35 +++++
 pkgs/by-name/ir/iruby/gemset.nix              | 135 ++++++++++++++++++
 pkgs/by-name/ir/iruby/package.nix             |  46 ++++++
 pkgs/by-name/ir/iruby/update.sh               |  18 +++
 pkgs/top-level/all-packages.nix               |   2 -
 11 files changed, 236 insertions(+), 238 deletions(-)
 delete mode 100644 pkgs/applications/editors/jupyter-kernels/iruby/Gemfile
 delete mode 100644 pkgs/applications/editors/jupyter-kernels/iruby/Gemfile.lock
 delete mode 100644 pkgs/applications/editors/jupyter-kernels/iruby/default.nix
 delete mode 100644 pkgs/applications/editors/jupyter-kernels/iruby/gemset.nix
 delete mode 100755 pkgs/applications/editors/jupyter-kernels/iruby/update.sh
 create mode 100644 pkgs/by-name/ir/iruby/Gemfile
 create mode 100644 pkgs/by-name/ir/iruby/Gemfile.lock
 create mode 100644 pkgs/by-name/ir/iruby/gemset.nix
 create mode 100644 pkgs/by-name/ir/iruby/package.nix
 create mode 100755 pkgs/by-name/ir/iruby/update.sh

diff --git a/pkgs/applications/editors/jupyter-kernels/iruby/Gemfile b/pkgs/applications/editors/jupyter-kernels/iruby/Gemfile
deleted file mode 100644
index 5a1f1d091a6b..000000000000
--- a/pkgs/applications/editors/jupyter-kernels/iruby/Gemfile
+++ /dev/null
@@ -1,2 +0,0 @@
-source 'https://rubygems.org'
-gem 'iruby', "0.7.4"
diff --git a/pkgs/applications/editors/jupyter-kernels/iruby/Gemfile.lock b/pkgs/applications/editors/jupyter-kernels/iruby/Gemfile.lock
deleted file mode 100644
index 5d59b8e03df0..000000000000
--- a/pkgs/applications/editors/jupyter-kernels/iruby/Gemfile.lock
+++ /dev/null
@@ -1,35 +0,0 @@
-GEM
-  remote: https://rubygems.org/
-  specs:
-    data_uri (0.1.0)
-    ffi (1.15.5)
-    ffi-rzmq (2.0.7)
-      ffi-rzmq-core (>= 1.0.7)
-    ffi-rzmq-core (1.0.7)
-      ffi
-    io-console (0.6.0)
-    irb (1.7.4)
-      reline (>= 0.3.6)
-    iruby (0.7.4)
-      data_uri (~> 0.1)
-      ffi-rzmq
-      irb
-      mime-types (>= 3.3.1)
-      multi_json (~> 1.11)
-      native-package-installer
-    mime-types (3.5.1)
-      mime-types-data (~> 3.2015)
-    mime-types-data (3.2023.0808)
-    multi_json (1.15.0)
-    native-package-installer (1.1.8)
-    reline (0.3.8)
-      io-console (~> 0.5)
-
-PLATFORMS
-  ruby
-
-DEPENDENCIES
-  iruby (= 0.7.4)
-
-BUNDLED WITH
-   2.4.19
diff --git a/pkgs/applications/editors/jupyter-kernels/iruby/default.nix b/pkgs/applications/editors/jupyter-kernels/iruby/default.nix
deleted file mode 100644
index 26da29208d3a..000000000000
--- a/pkgs/applications/editors/jupyter-kernels/iruby/default.nix
+++ /dev/null
@@ -1,46 +0,0 @@
-{
-  lib,
-  bundlerApp,
-}:
-
-# Jupyter console:
-# nix run --impure --expr 'with import <nixpkgs> {}; jupyter-console.withSingleKernel iruby.definition'
-
-# Jupyter notebook:
-# nix run --impure --expr 'with import <nixpkgs> {}; jupyter.override { definitions.iruby = iruby.definition; }'
-
-let
-  self = bundlerApp {
-    pname = "iruby";
-    gemdir = ./.;
-    exes = [ "iruby" ];
-
-    passthru = {
-      definition = {
-        displayName = "IRuby";
-        argv = [
-          "${self}/bin/iruby"
-          "kernel"
-          "{connection_file}"
-        ];
-        language = "ruby";
-        logo32 = null;
-        logo64 = null;
-      };
-    };
-
-    meta = {
-      description = "Ruby kernel for Jupyter";
-      homepage = "https://github.com/SciRuby/iruby";
-      license = lib.licenses.mit;
-      maintainers = with lib.maintainers; [
-        costrouc
-        thomasjm
-      ];
-      platforms = lib.platforms.unix;
-    };
-  };
-
-in
-
-self
diff --git a/pkgs/applications/editors/jupyter-kernels/iruby/gemset.nix b/pkgs/applications/editors/jupyter-kernels/iruby/gemset.nix
deleted file mode 100644
index 932a0b79221e..000000000000
--- a/pkgs/applications/editors/jupyter-kernels/iruby/gemset.nix
+++ /dev/null
@@ -1,135 +0,0 @@
-{
-  data_uri = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0fzkxgdxrlbfl4537y3n9mjxbm28kir639gcw3x47ffchwsgdcky";
-      type = "gem";
-    };
-    version = "0.1.0";
-  };
-  ffi = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "1862ydmclzy1a0cjbvm8dz7847d9rch495ib0zb64y84d3xd4bkg";
-      type = "gem";
-    };
-    version = "1.15.5";
-  };
-  ffi-rzmq = {
-    dependencies = [ "ffi-rzmq-core" ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "14a5kxfnf8l3ngyk8hgmk30z07aj1324ll8i48z67ps6pz2kpsrg";
-      type = "gem";
-    };
-    version = "2.0.7";
-  };
-  ffi-rzmq-core = {
-    dependencies = [ "ffi" ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0amkbvljpjfnv0jpdmz71p1i3mqbhyrnhamjn566w0c01xd64hb5";
-      type = "gem";
-    };
-    version = "1.0.7";
-  };
-  io-console = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0dikardh14c72gd9ypwh8dim41wvqmzfzf35mincaj5yals9m7ff";
-      type = "gem";
-    };
-    version = "0.6.0";
-  };
-  irb = {
-    dependencies = [ "reline" ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "158ca10kj3qqnql5g8f1g2arsnhgdl79mg74manpf8ldkwjjn3n8";
-      type = "gem";
-    };
-    version = "1.7.4";
-  };
-  iruby = {
-    dependencies = [
-      "data_uri"
-      "ffi-rzmq"
-      "irb"
-      "mime-types"
-      "multi_json"
-      "native-package-installer"
-    ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0856ncjk7akm55gxcnhfmv426xsl4ryywdxrqbwgphwpqwm9w8fc";
-      type = "gem";
-    };
-    version = "0.7.4";
-  };
-  mime-types = {
-    dependencies = [ "mime-types-data" ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0q8d881k1b3rbsfcdi3fx0b5vpdr5wcrhn88r2d9j7zjdkxp5mw5";
-      type = "gem";
-    };
-    version = "3.5.1";
-  };
-  mime-types-data = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "17zdim7kzrh5j8c97vjqp4xp78wbyz7smdp4hi5iyzk0s9imdn5a";
-      type = "gem";
-    };
-    version = "3.2023.0808";
-  };
-  multi_json = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0pb1g1y3dsiahavspyzkdy39j4q377009f6ix0bh1ag4nqw43l0z";
-      type = "gem";
-    };
-    version = "1.15.0";
-  };
-  native-package-installer = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "004wx9xhcam92g1d4ybvrl1yqablm2svalyck9sq4igy9nwkz9nb";
-      type = "gem";
-    };
-    version = "1.1.8";
-  };
-  reline = {
-    dependencies = [ "io-console" ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0lv1nv7z63n4qmsm3h5h273m7daxngkcq8ynkk9j8lmn7jji98lb";
-      type = "gem";
-    };
-    version = "0.3.8";
-  };
-}
diff --git a/pkgs/applications/editors/jupyter-kernels/iruby/update.sh b/pkgs/applications/editors/jupyter-kernels/iruby/update.sh
deleted file mode 100755
index 11ae225a79b5..000000000000
--- a/pkgs/applications/editors/jupyter-kernels/iruby/update.sh
+++ /dev/null
@@ -1,18 +0,0 @@
-#! /usr/bin/env nix-shell
-#! nix-shell -i bash -p curl jq bundler bundix ruby
-
-set -eu -o pipefail
-
-cd "$(dirname "$0")"
-
-# Update Gemfile with the latest iruby version
-echo "source 'https://rubygems.org'" > Gemfile
-echo -n "gem 'iruby', " >> Gemfile
-curl https://rubygems.org/api/v1/gems/iruby.json | jq .version >> Gemfile
-
-# Regenerate Gemfile.lock
-export BUNDLE_FORCE_RUBY_PLATFORM=1
-bundle lock
-
-# Regenerate gemset.nix
-bundix -l
diff --git a/pkgs/by-name/ir/iruby/Gemfile b/pkgs/by-name/ir/iruby/Gemfile
new file mode 100644
index 000000000000..5a1f1d091a6b
--- /dev/null
+++ b/pkgs/by-name/ir/iruby/Gemfile
@@ -0,0 +1,2 @@
+source 'https://rubygems.org'
+gem 'iruby', "0.7.4"
diff --git a/pkgs/by-name/ir/iruby/Gemfile.lock b/pkgs/by-name/ir/iruby/Gemfile.lock
new file mode 100644
index 000000000000..5d59b8e03df0
--- /dev/null
+++ b/pkgs/by-name/ir/iruby/Gemfile.lock
@@ -0,0 +1,35 @@
+GEM
+  remote: https://rubygems.org/
+  specs:
+    data_uri (0.1.0)
+    ffi (1.15.5)
+    ffi-rzmq (2.0.7)
+      ffi-rzmq-core (>= 1.0.7)
+    ffi-rzmq-core (1.0.7)
+      ffi
+    io-console (0.6.0)
+    irb (1.7.4)
+      reline (>= 0.3.6)
+    iruby (0.7.4)
+      data_uri (~> 0.1)
+      ffi-rzmq
+      irb
+      mime-types (>= 3.3.1)
+      multi_json (~> 1.11)
+      native-package-installer
+    mime-types (3.5.1)
+      mime-types-data (~> 3.2015)
+    mime-types-data (3.2023.0808)
+    multi_json (1.15.0)
+    native-package-installer (1.1.8)
+    reline (0.3.8)
+      io-console (~> 0.5)
+
+PLATFORMS
+  ruby
+
+DEPENDENCIES
+  iruby (= 0.7.4)
+
+BUNDLED WITH
+   2.4.19
diff --git a/pkgs/by-name/ir/iruby/gemset.nix b/pkgs/by-name/ir/iruby/gemset.nix
new file mode 100644
index 000000000000..932a0b79221e
--- /dev/null
+++ b/pkgs/by-name/ir/iruby/gemset.nix
@@ -0,0 +1,135 @@
+{
+  data_uri = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0fzkxgdxrlbfl4537y3n9mjxbm28kir639gcw3x47ffchwsgdcky";
+      type = "gem";
+    };
+    version = "0.1.0";
+  };
+  ffi = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1862ydmclzy1a0cjbvm8dz7847d9rch495ib0zb64y84d3xd4bkg";
+      type = "gem";
+    };
+    version = "1.15.5";
+  };
+  ffi-rzmq = {
+    dependencies = [ "ffi-rzmq-core" ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "14a5kxfnf8l3ngyk8hgmk30z07aj1324ll8i48z67ps6pz2kpsrg";
+      type = "gem";
+    };
+    version = "2.0.7";
+  };
+  ffi-rzmq-core = {
+    dependencies = [ "ffi" ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0amkbvljpjfnv0jpdmz71p1i3mqbhyrnhamjn566w0c01xd64hb5";
+      type = "gem";
+    };
+    version = "1.0.7";
+  };
+  io-console = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0dikardh14c72gd9ypwh8dim41wvqmzfzf35mincaj5yals9m7ff";
+      type = "gem";
+    };
+    version = "0.6.0";
+  };
+  irb = {
+    dependencies = [ "reline" ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "158ca10kj3qqnql5g8f1g2arsnhgdl79mg74manpf8ldkwjjn3n8";
+      type = "gem";
+    };
+    version = "1.7.4";
+  };
+  iruby = {
+    dependencies = [
+      "data_uri"
+      "ffi-rzmq"
+      "irb"
+      "mime-types"
+      "multi_json"
+      "native-package-installer"
+    ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0856ncjk7akm55gxcnhfmv426xsl4ryywdxrqbwgphwpqwm9w8fc";
+      type = "gem";
+    };
+    version = "0.7.4";
+  };
+  mime-types = {
+    dependencies = [ "mime-types-data" ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0q8d881k1b3rbsfcdi3fx0b5vpdr5wcrhn88r2d9j7zjdkxp5mw5";
+      type = "gem";
+    };
+    version = "3.5.1";
+  };
+  mime-types-data = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "17zdim7kzrh5j8c97vjqp4xp78wbyz7smdp4hi5iyzk0s9imdn5a";
+      type = "gem";
+    };
+    version = "3.2023.0808";
+  };
+  multi_json = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0pb1g1y3dsiahavspyzkdy39j4q377009f6ix0bh1ag4nqw43l0z";
+      type = "gem";
+    };
+    version = "1.15.0";
+  };
+  native-package-installer = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "004wx9xhcam92g1d4ybvrl1yqablm2svalyck9sq4igy9nwkz9nb";
+      type = "gem";
+    };
+    version = "1.1.8";
+  };
+  reline = {
+    dependencies = [ "io-console" ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0lv1nv7z63n4qmsm3h5h273m7daxngkcq8ynkk9j8lmn7jji98lb";
+      type = "gem";
+    };
+    version = "0.3.8";
+  };
+}
diff --git a/pkgs/by-name/ir/iruby/package.nix b/pkgs/by-name/ir/iruby/package.nix
new file mode 100644
index 000000000000..26da29208d3a
--- /dev/null
+++ b/pkgs/by-name/ir/iruby/package.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  bundlerApp,
+}:
+
+# Jupyter console:
+# nix run --impure --expr 'with import <nixpkgs> {}; jupyter-console.withSingleKernel iruby.definition'
+
+# Jupyter notebook:
+# nix run --impure --expr 'with import <nixpkgs> {}; jupyter.override { definitions.iruby = iruby.definition; }'
+
+let
+  self = bundlerApp {
+    pname = "iruby";
+    gemdir = ./.;
+    exes = [ "iruby" ];
+
+    passthru = {
+      definition = {
+        displayName = "IRuby";
+        argv = [
+          "${self}/bin/iruby"
+          "kernel"
+          "{connection_file}"
+        ];
+        language = "ruby";
+        logo32 = null;
+        logo64 = null;
+      };
+    };
+
+    meta = {
+      description = "Ruby kernel for Jupyter";
+      homepage = "https://github.com/SciRuby/iruby";
+      license = lib.licenses.mit;
+      maintainers = with lib.maintainers; [
+        costrouc
+        thomasjm
+      ];
+      platforms = lib.platforms.unix;
+    };
+  };
+
+in
+
+self
diff --git a/pkgs/by-name/ir/iruby/update.sh b/pkgs/by-name/ir/iruby/update.sh
new file mode 100755
index 000000000000..11ae225a79b5
--- /dev/null
+++ b/pkgs/by-name/ir/iruby/update.sh
@@ -0,0 +1,18 @@
+#! /usr/bin/env nix-shell
+#! nix-shell -i bash -p curl jq bundler bundix ruby
+
+set -eu -o pipefail
+
+cd "$(dirname "$0")"
+
+# Update Gemfile with the latest iruby version
+echo "source 'https://rubygems.org'" > Gemfile
+echo -n "gem 'iruby', " >> Gemfile
+curl https://rubygems.org/api/v1/gems/iruby.json | jq .version >> Gemfile
+
+# Regenerate Gemfile.lock
+export BUNDLE_FORCE_RUBY_PLATFORM=1
+bundle lock
+
+# Regenerate gemset.nix
+bundix -l
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 11d6f6fa7141..ab50b42b4d47 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3315,8 +3315,6 @@ with pkgs;
     packages = config.ihaskell.packages or (_: [ ]);
   };
 
-  iruby = callPackage ../applications/editors/jupyter-kernels/iruby { };
-
   ilspycmd = callPackage ../development/tools/ilspycmd {
     inherit (darwin) autoSignDarwinBinariesHook;
   };
