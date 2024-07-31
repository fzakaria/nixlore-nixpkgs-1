From: "amesgen" <amesgen@amesgen.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] cddl: move to by-name
Date: Wed, 31 Jul 2024 20:35:25 +0000
Message-ID: <331374.patch.13a894ff1ced@nixpkgs.nixlore.dev>
In-Reply-To: <331374@nixpkgs.nixlore.dev>
References: <331374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331374/commits/13a894ff1ced5e49359bff45b46e368b05dfd299
X-GitHub-Login: amesgen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cd/cddl/Gemfile             |   2 +
 pkgs/by-name/cd/cddl/Gemfile.lock        |  40 +++++++
 pkgs/by-name/cd/cddl/gemset.nix          | 145 +++++++++++++++++++++++
 pkgs/by-name/cd/cddl/package.nix         |  41 +++++++
 pkgs/development/tools/cddl/Gemfile      |   2 -
 pkgs/development/tools/cddl/Gemfile.lock |  40 -------
 pkgs/development/tools/cddl/default.nix  |  41 -------
 pkgs/development/tools/cddl/gemset.nix   | 145 -----------------------
 pkgs/top-level/all-packages.nix          |   2 -
 9 files changed, 228 insertions(+), 230 deletions(-)
 create mode 100644 pkgs/by-name/cd/cddl/Gemfile
 create mode 100644 pkgs/by-name/cd/cddl/Gemfile.lock
 create mode 100644 pkgs/by-name/cd/cddl/gemset.nix
 create mode 100644 pkgs/by-name/cd/cddl/package.nix
 delete mode 100644 pkgs/development/tools/cddl/Gemfile
 delete mode 100644 pkgs/development/tools/cddl/Gemfile.lock
 delete mode 100644 pkgs/development/tools/cddl/default.nix
 delete mode 100644 pkgs/development/tools/cddl/gemset.nix

diff --git a/pkgs/by-name/cd/cddl/Gemfile b/pkgs/by-name/cd/cddl/Gemfile
new file mode 100644
index 000000000000..2ba729084f1a
--- /dev/null
+++ b/pkgs/by-name/cd/cddl/Gemfile
@@ -0,0 +1,2 @@
+source 'https://rubygems.org'
+gem 'cddl'
diff --git a/pkgs/by-name/cd/cddl/Gemfile.lock b/pkgs/by-name/cd/cddl/Gemfile.lock
new file mode 100644
index 000000000000..24afe0d41838
--- /dev/null
+++ b/pkgs/by-name/cd/cddl/Gemfile.lock
@@ -0,0 +1,40 @@
+GEM
+  remote: https://rubygems.org/
+  specs:
+    abnc (0.1.1)
+    abnftt (0.2.4)
+    base32 (0.3.4)
+    cbor-canonical (0.1.2)
+    cbor-deterministic (0.1.3)
+    cbor-diag (0.8.7)
+      cbor-canonical
+      cbor-deterministic
+      cbor-packed
+      json_pure
+      neatjson
+      treetop (~> 1)
+    cbor-packed (0.1.5)
+    cddl (0.10.3)
+      abnc
+      abnftt
+      base32 (~> 0.3)
+      cbor-diag
+      colorize
+      json_pure
+      regexp-examples
+    colorize (1.1.0)
+    json_pure (2.7.1)
+    neatjson (0.10.5)
+    polyglot (0.3.5)
+    regexp-examples (1.5.1)
+    treetop (1.6.12)
+      polyglot (~> 0.3)
+
+PLATFORMS
+  ruby
+
+DEPENDENCIES
+  cddl
+
+BUNDLED WITH
+   2.3.25
diff --git a/pkgs/by-name/cd/cddl/gemset.nix b/pkgs/by-name/cd/cddl/gemset.nix
new file mode 100644
index 000000000000..1f19c3920bdf
--- /dev/null
+++ b/pkgs/by-name/cd/cddl/gemset.nix
@@ -0,0 +1,145 @@
+{
+  abnc = {
+    groups = ["default"];
+    platforms = [];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "0yj09gc9w208wsy0d45vzha4zfwxdpsqvkm9vms0chm4lxdwdg9x";
+      type = "gem";
+    };
+    version = "0.1.1";
+  };
+  abnftt = {
+    groups = ["default"];
+    platforms = [];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1z7ibh0xv9mqk61rvvmz9fnfk6hffvnppqd8fx61vazjhisi9bcs";
+      type = "gem";
+    };
+    version = "0.2.4";
+  };
+  base32 = {
+    groups = ["default"];
+    platforms = [];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1fjs0l3c5g9qxwp43kcnhc45slx29yjb6m6jxbb2x1krgjmi166b";
+      type = "gem";
+    };
+    version = "0.3.4";
+  };
+  cbor-canonical = {
+    groups = ["default"];
+    platforms = [];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1fhj51s5d9b9spw096sb0p92bgilw9hrsay383563dh913j2jn11";
+      type = "gem";
+    };
+    version = "0.1.2";
+  };
+  cbor-deterministic = {
+    groups = ["default"];
+    platforms = [];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1w1mg4mn1dhlxlbijxpzja8m8ggrjs0hzkzvnaazw9zm1ji6dpba";
+      type = "gem";
+    };
+    version = "0.1.3";
+  };
+  cbor-diag = {
+    dependencies = ["cbor-canonical" "cbor-deterministic" "cbor-packed" "json_pure" "neatjson" "treetop"];
+    groups = ["default"];
+    platforms = [];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "0rwd88xngbjamgydj9rg3wvgl53pfzhal2n702s9afa1yp8mjm51";
+      type = "gem";
+    };
+    version = "0.8.7";
+  };
+  cbor-packed = {
+    groups = ["default"];
+    platforms = [];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1dijyj7rivi39h34f32fx7k4xvngldf569i0372n1z6w01nv761l";
+      type = "gem";
+    };
+    version = "0.1.5";
+  };
+  cddl = {
+    dependencies = ["abnc" "abnftt" "base32" "cbor-diag" "colorize" "json_pure" "regexp-examples"];
+    groups = ["default"];
+    platforms = [];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1qll1qvn3g75r742kr4da7240zdk2qj4vh325965rrjqp8brz23q";
+      type = "gem";
+    };
+    version = "0.10.3";
+  };
+  colorize = {
+    groups = ["default"];
+    platforms = [];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "0dy8ryhcdzgmbvj7jpa1qq3bhhk1m7a2pz6ip0m6dxh30rzj7d9h";
+      type = "gem";
+    };
+    version = "1.1.0";
+  };
+  json_pure = {
+    groups = ["default"];
+    platforms = [];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "09w7f7xlcas9irlaavhz0rnh17cjvjmmqm07drgghx5gwjcrar31";
+      type = "gem";
+    };
+    version = "2.7.1";
+  };
+  neatjson = {
+    groups = ["default"];
+    platforms = [];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "0wm1lq8yl6rzysh3wg6fa55w5534k6ppiz0qb7jyvdy582mk5i0s";
+      type = "gem";
+    };
+    version = "0.10.5";
+  };
+  polyglot = {
+    groups = ["default"];
+    platforms = [];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1bqnxwyip623d8pr29rg6m8r0hdg08fpr2yb74f46rn1wgsnxmjr";
+      type = "gem";
+    };
+    version = "0.3.5";
+  };
+  regexp-examples = {
+    groups = ["default"];
+    platforms = [];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "0wfkwczjn62qq3z96dxk43m0gh6d5cajx9pxkanvk88d3yqnx29v";
+      type = "gem";
+    };
+    version = "1.5.1";
+  };
+  treetop = {
+    dependencies = ["polyglot"];
+    groups = ["default"];
+    platforms = [];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "0adc8qblz8ii668r3rksjx83p675iryh52rvdvysimx2hkbasj7d";
+      type = "gem";
+    };
+    version = "1.6.12";
+  };
+}
diff --git a/pkgs/by-name/cd/cddl/package.nix b/pkgs/by-name/cd/cddl/package.nix
new file mode 100644
index 000000000000..3192a1d4ffbe
--- /dev/null
+++ b/pkgs/by-name/cd/cddl/package.nix
@@ -0,0 +1,41 @@
+{ lib
+, bundlerApp
+, bundlerUpdateScript
+, makeBinaryWrapper
+}:
+
+bundlerApp rec {
+  pname = "cddl";
+
+  gemfile = ./Gemfile;
+  lockfile = ./Gemfile.lock;
+
+  gemset = lib.recursiveUpdate (import ./gemset.nix) ({
+    "cddl" = {
+      dontBuild = false;
+      # setting env vars is not supported by patchShebangs
+      postPatch = ''
+        sed -i 's\#!/usr/bin/env RUBY_THREAD_VM_STACK_SIZE=5000000\#!/usr/bin/env\' bin/cddl
+      '';
+    };
+  });
+
+  exes = [ "cddl" ];
+
+  nativeBuildInputs = [ makeBinaryWrapper ];
+
+  postBuild = ''
+    wrapProgram $out/bin/cddl \
+      --set RUBY_THREAD_VM_STACK_SIZE 5000000
+  '';
+
+  passthru.updateScript = bundlerUpdateScript "cddl";
+
+  meta = with lib; {
+    description = "Parser, generator, and validator for CDDL";
+    homepage    = "https://rubygems.org/gems/cddl";
+    license     = with licenses; mit;
+    maintainers = with maintainers; [ fdns nicknovitski amesgen ];
+    platforms   = platforms.unix;
+  };
+}
diff --git a/pkgs/development/tools/cddl/Gemfile b/pkgs/development/tools/cddl/Gemfile
deleted file mode 100644
index 2ba729084f1a..000000000000
--- a/pkgs/development/tools/cddl/Gemfile
+++ /dev/null
@@ -1,2 +0,0 @@
-source 'https://rubygems.org'
-gem 'cddl'
diff --git a/pkgs/development/tools/cddl/Gemfile.lock b/pkgs/development/tools/cddl/Gemfile.lock
deleted file mode 100644
index 24afe0d41838..000000000000
--- a/pkgs/development/tools/cddl/Gemfile.lock
+++ /dev/null
@@ -1,40 +0,0 @@
-GEM
-  remote: https://rubygems.org/
-  specs:
-    abnc (0.1.1)
-    abnftt (0.2.4)
-    base32 (0.3.4)
-    cbor-canonical (0.1.2)
-    cbor-deterministic (0.1.3)
-    cbor-diag (0.8.7)
-      cbor-canonical
-      cbor-deterministic
-      cbor-packed
-      json_pure
-      neatjson
-      treetop (~> 1)
-    cbor-packed (0.1.5)
-    cddl (0.10.3)
-      abnc
-      abnftt
-      base32 (~> 0.3)
-      cbor-diag
-      colorize
-      json_pure
-      regexp-examples
-    colorize (1.1.0)
-    json_pure (2.7.1)
-    neatjson (0.10.5)
-    polyglot (0.3.5)
-    regexp-examples (1.5.1)
-    treetop (1.6.12)
-      polyglot (~> 0.3)
-
-PLATFORMS
-  ruby
-
-DEPENDENCIES
-  cddl
-
-BUNDLED WITH
-   2.3.25
diff --git a/pkgs/development/tools/cddl/default.nix b/pkgs/development/tools/cddl/default.nix
deleted file mode 100644
index 3192a1d4ffbe..000000000000
--- a/pkgs/development/tools/cddl/default.nix
+++ /dev/null
@@ -1,41 +0,0 @@
-{ lib
-, bundlerApp
-, bundlerUpdateScript
-, makeBinaryWrapper
-}:
-
-bundlerApp rec {
-  pname = "cddl";
-
-  gemfile = ./Gemfile;
-  lockfile = ./Gemfile.lock;
-
-  gemset = lib.recursiveUpdate (import ./gemset.nix) ({
-    "cddl" = {
-      dontBuild = false;
-      # setting env vars is not supported by patchShebangs
-      postPatch = ''
-        sed -i 's\#!/usr/bin/env RUBY_THREAD_VM_STACK_SIZE=5000000\#!/usr/bin/env\' bin/cddl
-      '';
-    };
-  });
-
-  exes = [ "cddl" ];
-
-  nativeBuildInputs = [ makeBinaryWrapper ];
-
-  postBuild = ''
-    wrapProgram $out/bin/cddl \
-      --set RUBY_THREAD_VM_STACK_SIZE 5000000
-  '';
-
-  passthru.updateScript = bundlerUpdateScript "cddl";
-
-  meta = with lib; {
-    description = "Parser, generator, and validator for CDDL";
-    homepage    = "https://rubygems.org/gems/cddl";
-    license     = with licenses; mit;
-    maintainers = with maintainers; [ fdns nicknovitski amesgen ];
-    platforms   = platforms.unix;
-  };
-}
diff --git a/pkgs/development/tools/cddl/gemset.nix b/pkgs/development/tools/cddl/gemset.nix
deleted file mode 100644
index 1f19c3920bdf..000000000000
--- a/pkgs/development/tools/cddl/gemset.nix
+++ /dev/null
@@ -1,145 +0,0 @@
-{
-  abnc = {
-    groups = ["default"];
-    platforms = [];
-    source = {
-      remotes = ["https://rubygems.org"];
-      sha256 = "0yj09gc9w208wsy0d45vzha4zfwxdpsqvkm9vms0chm4lxdwdg9x";
-      type = "gem";
-    };
-    version = "0.1.1";
-  };
-  abnftt = {
-    groups = ["default"];
-    platforms = [];
-    source = {
-      remotes = ["https://rubygems.org"];
-      sha256 = "1z7ibh0xv9mqk61rvvmz9fnfk6hffvnppqd8fx61vazjhisi9bcs";
-      type = "gem";
-    };
-    version = "0.2.4";
-  };
-  base32 = {
-    groups = ["default"];
-    platforms = [];
-    source = {
-      remotes = ["https://rubygems.org"];
-      sha256 = "1fjs0l3c5g9qxwp43kcnhc45slx29yjb6m6jxbb2x1krgjmi166b";
-      type = "gem";
-    };
-    version = "0.3.4";
-  };
-  cbor-canonical = {
-    groups = ["default"];
-    platforms = [];
-    source = {
-      remotes = ["https://rubygems.org"];
-      sha256 = "1fhj51s5d9b9spw096sb0p92bgilw9hrsay383563dh913j2jn11";
-      type = "gem";
-    };
-    version = "0.1.2";
-  };
-  cbor-deterministic = {
-    groups = ["default"];
-    platforms = [];
-    source = {
-      remotes = ["https://rubygems.org"];
-      sha256 = "1w1mg4mn1dhlxlbijxpzja8m8ggrjs0hzkzvnaazw9zm1ji6dpba";
-      type = "gem";
-    };
-    version = "0.1.3";
-  };
-  cbor-diag = {
-    dependencies = ["cbor-canonical" "cbor-deterministic" "cbor-packed" "json_pure" "neatjson" "treetop"];
-    groups = ["default"];
-    platforms = [];
-    source = {
-      remotes = ["https://rubygems.org"];
-      sha256 = "0rwd88xngbjamgydj9rg3wvgl53pfzhal2n702s9afa1yp8mjm51";
-      type = "gem";
-    };
-    version = "0.8.7";
-  };
-  cbor-packed = {
-    groups = ["default"];
-    platforms = [];
-    source = {
-      remotes = ["https://rubygems.org"];
-      sha256 = "1dijyj7rivi39h34f32fx7k4xvngldf569i0372n1z6w01nv761l";
-      type = "gem";
-    };
-    version = "0.1.5";
-  };
-  cddl = {
-    dependencies = ["abnc" "abnftt" "base32" "cbor-diag" "colorize" "json_pure" "regexp-examples"];
-    groups = ["default"];
-    platforms = [];
-    source = {
-      remotes = ["https://rubygems.org"];
-      sha256 = "1qll1qvn3g75r742kr4da7240zdk2qj4vh325965rrjqp8brz23q";
-      type = "gem";
-    };
-    version = "0.10.3";
-  };
-  colorize = {
-    groups = ["default"];
-    platforms = [];
-    source = {
-      remotes = ["https://rubygems.org"];
-      sha256 = "0dy8ryhcdzgmbvj7jpa1qq3bhhk1m7a2pz6ip0m6dxh30rzj7d9h";
-      type = "gem";
-    };
-    version = "1.1.0";
-  };
-  json_pure = {
-    groups = ["default"];
-    platforms = [];
-    source = {
-      remotes = ["https://rubygems.org"];
-      sha256 = "09w7f7xlcas9irlaavhz0rnh17cjvjmmqm07drgghx5gwjcrar31";
-      type = "gem";
-    };
-    version = "2.7.1";
-  };
-  neatjson = {
-    groups = ["default"];
-    platforms = [];
-    source = {
-      remotes = ["https://rubygems.org"];
-      sha256 = "0wm1lq8yl6rzysh3wg6fa55w5534k6ppiz0qb7jyvdy582mk5i0s";
-      type = "gem";
-    };
-    version = "0.10.5";
-  };
-  polyglot = {
-    groups = ["default"];
-    platforms = [];
-    source = {
-      remotes = ["https://rubygems.org"];
-      sha256 = "1bqnxwyip623d8pr29rg6m8r0hdg08fpr2yb74f46rn1wgsnxmjr";
-      type = "gem";
-    };
-    version = "0.3.5";
-  };
-  regexp-examples = {
-    groups = ["default"];
-    platforms = [];
-    source = {
-      remotes = ["https://rubygems.org"];
-      sha256 = "0wfkwczjn62qq3z96dxk43m0gh6d5cajx9pxkanvk88d3yqnx29v";
-      type = "gem";
-    };
-    version = "1.5.1";
-  };
-  treetop = {
-    dependencies = ["polyglot"];
-    groups = ["default"];
-    platforms = [];
-    source = {
-      remotes = ["https://rubygems.org"];
-      sha256 = "0adc8qblz8ii668r3rksjx83p675iryh52rvdvysimx2hkbasj7d";
-      type = "gem";
-    };
-    version = "1.6.12";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 09ec5802f303..04fdab284479 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4460,8 +4460,6 @@ with pkgs;
 
   cbftp = callPackage ../tools/networking/cbftp { };
 
-  cddl = callPackage ../development/tools/cddl { };
-
   cedille = callPackage ../applications/science/logic/cedille
                           { inherit (haskellPackages) alex happy Agda ghcWithPackages;
                           };
