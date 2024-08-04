From: "amesgen" <amesgen@amesgen.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] cbor-diag: move to by-name
Date: Sun, 04 Aug 2024 13:17:00 +0000
Message-ID: <332241.patch.50118841a98e@nixpkgs.nixlore.dev>
In-Reply-To: <332241@nixpkgs.nixlore.dev>
References: <332241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332241/commits/50118841a98e157bd8e186714f23853ffd82d24f
X-GitHub-Login: amesgen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cb/cbor-diag/Gemfile             |  2 +
 pkgs/by-name/cb/cbor-diag/Gemfile.lock        | 27 ++++++
 pkgs/by-name/cb/cbor-diag/gemset.nix          | 84 +++++++++++++++++++
 pkgs/by-name/cb/cbor-diag/package.nix         | 35 ++++++++
 pkgs/development/tools/cbor-diag/Gemfile      |  2 -
 pkgs/development/tools/cbor-diag/Gemfile.lock | 27 ------
 pkgs/development/tools/cbor-diag/default.nix  | 35 --------
 pkgs/development/tools/cbor-diag/gemset.nix   | 84 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 9 files changed, 148 insertions(+), 150 deletions(-)
 create mode 100644 pkgs/by-name/cb/cbor-diag/Gemfile
 create mode 100644 pkgs/by-name/cb/cbor-diag/Gemfile.lock
 create mode 100644 pkgs/by-name/cb/cbor-diag/gemset.nix
 create mode 100644 pkgs/by-name/cb/cbor-diag/package.nix
 delete mode 100644 pkgs/development/tools/cbor-diag/Gemfile
 delete mode 100644 pkgs/development/tools/cbor-diag/Gemfile.lock
 delete mode 100644 pkgs/development/tools/cbor-diag/default.nix
 delete mode 100644 pkgs/development/tools/cbor-diag/gemset.nix

diff --git a/pkgs/by-name/cb/cbor-diag/Gemfile b/pkgs/by-name/cb/cbor-diag/Gemfile
new file mode 100644
index 000000000000..798e507460eb
--- /dev/null
+++ b/pkgs/by-name/cb/cbor-diag/Gemfile
@@ -0,0 +1,2 @@
+source 'https://rubygems.org'
+gem 'cbor-diag'
diff --git a/pkgs/by-name/cb/cbor-diag/Gemfile.lock b/pkgs/by-name/cb/cbor-diag/Gemfile.lock
new file mode 100644
index 000000000000..4a4fc73d4b32
--- /dev/null
+++ b/pkgs/by-name/cb/cbor-diag/Gemfile.lock
@@ -0,0 +1,27 @@
+GEM
+  remote: https://rubygems.org/
+  specs:
+    cbor-canonical (0.1.2)
+    cbor-deterministic (0.1.3)
+    cbor-diag (0.8.8)
+      cbor-canonical
+      cbor-deterministic
+      cbor-packed
+      json_pure
+      neatjson
+      treetop (~> 1)
+    cbor-packed (0.1.5)
+    json_pure (2.7.2)
+    neatjson (0.10.5)
+    polyglot (0.3.5)
+    treetop (1.6.12)
+      polyglot (~> 0.3)
+
+PLATFORMS
+  ruby
+
+DEPENDENCIES
+  cbor-diag
+
+BUNDLED WITH
+   2.5.16
diff --git a/pkgs/by-name/cb/cbor-diag/gemset.nix b/pkgs/by-name/cb/cbor-diag/gemset.nix
new file mode 100644
index 000000000000..647be4ab6535
--- /dev/null
+++ b/pkgs/by-name/cb/cbor-diag/gemset.nix
@@ -0,0 +1,84 @@
+{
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
+      sha256 = "12gicnz857iin9lhbrigyqz4v8fan9lq4sd56rfcb2c7a8azvmz9";
+      type = "gem";
+    };
+    version = "0.8.8";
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
+  json_pure = {
+    groups = ["default"];
+    platforms = [];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "13b4dminf6znfwvj8d61w6dar9zrxnndrmiig19adbliv0haxmlr";
+      type = "gem";
+    };
+    version = "2.7.2";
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
diff --git a/pkgs/by-name/cb/cbor-diag/package.nix b/pkgs/by-name/cb/cbor-diag/package.nix
new file mode 100644
index 000000000000..d0fb1a2cffa1
--- /dev/null
+++ b/pkgs/by-name/cb/cbor-diag/package.nix
@@ -0,0 +1,35 @@
+{ lib, bundlerApp, bundlerUpdateScript }:
+
+bundlerApp {
+  pname = "cbor-diag";
+
+  gemdir = ./.;
+
+  exes = [
+    "cbor2diag.rb"
+    "cbor2json.rb"
+    "cbor2pretty.rb"
+    "cbor2yaml.rb"
+    "cborseq2diag.rb"
+    "cborseq2json.rb"
+    "cborseq2neatjson.rb"
+    "cborseq2yaml.rb"
+    "diag2cbor.rb"
+    "diag2pretty.rb"
+    "json2cbor.rb"
+    "json2pretty.rb"
+    "pretty2cbor.rb"
+    "pretty2diag.rb"
+    "yaml2cbor.rb"
+  ];
+
+  passthru.updateScript = bundlerUpdateScript "cbor-diag";
+
+  meta = with lib; {
+    description = "CBOR diagnostic utilities";
+    homepage    = "https://github.com/cabo/cbor-diag";
+    license     = with licenses; asl20;
+    maintainers = with maintainers; [ fdns nicknovitski amesgen ];
+    platforms   = platforms.unix;
+  };
+}
diff --git a/pkgs/development/tools/cbor-diag/Gemfile b/pkgs/development/tools/cbor-diag/Gemfile
deleted file mode 100644
index 798e507460eb..000000000000
--- a/pkgs/development/tools/cbor-diag/Gemfile
+++ /dev/null
@@ -1,2 +0,0 @@
-source 'https://rubygems.org'
-gem 'cbor-diag'
diff --git a/pkgs/development/tools/cbor-diag/Gemfile.lock b/pkgs/development/tools/cbor-diag/Gemfile.lock
deleted file mode 100644
index 4a4fc73d4b32..000000000000
--- a/pkgs/development/tools/cbor-diag/Gemfile.lock
+++ /dev/null
@@ -1,27 +0,0 @@
-GEM
-  remote: https://rubygems.org/
-  specs:
-    cbor-canonical (0.1.2)
-    cbor-deterministic (0.1.3)
-    cbor-diag (0.8.8)
-      cbor-canonical
-      cbor-deterministic
-      cbor-packed
-      json_pure
-      neatjson
-      treetop (~> 1)
-    cbor-packed (0.1.5)
-    json_pure (2.7.2)
-    neatjson (0.10.5)
-    polyglot (0.3.5)
-    treetop (1.6.12)
-      polyglot (~> 0.3)
-
-PLATFORMS
-  ruby
-
-DEPENDENCIES
-  cbor-diag
-
-BUNDLED WITH
-   2.5.16
diff --git a/pkgs/development/tools/cbor-diag/default.nix b/pkgs/development/tools/cbor-diag/default.nix
deleted file mode 100644
index d0fb1a2cffa1..000000000000
--- a/pkgs/development/tools/cbor-diag/default.nix
+++ /dev/null
@@ -1,35 +0,0 @@
-{ lib, bundlerApp, bundlerUpdateScript }:
-
-bundlerApp {
-  pname = "cbor-diag";
-
-  gemdir = ./.;
-
-  exes = [
-    "cbor2diag.rb"
-    "cbor2json.rb"
-    "cbor2pretty.rb"
-    "cbor2yaml.rb"
-    "cborseq2diag.rb"
-    "cborseq2json.rb"
-    "cborseq2neatjson.rb"
-    "cborseq2yaml.rb"
-    "diag2cbor.rb"
-    "diag2pretty.rb"
-    "json2cbor.rb"
-    "json2pretty.rb"
-    "pretty2cbor.rb"
-    "pretty2diag.rb"
-    "yaml2cbor.rb"
-  ];
-
-  passthru.updateScript = bundlerUpdateScript "cbor-diag";
-
-  meta = with lib; {
-    description = "CBOR diagnostic utilities";
-    homepage    = "https://github.com/cabo/cbor-diag";
-    license     = with licenses; asl20;
-    maintainers = with maintainers; [ fdns nicknovitski amesgen ];
-    platforms   = platforms.unix;
-  };
-}
diff --git a/pkgs/development/tools/cbor-diag/gemset.nix b/pkgs/development/tools/cbor-diag/gemset.nix
deleted file mode 100644
index 647be4ab6535..000000000000
--- a/pkgs/development/tools/cbor-diag/gemset.nix
+++ /dev/null
@@ -1,84 +0,0 @@
-{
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
-      sha256 = "12gicnz857iin9lhbrigyqz4v8fan9lq4sd56rfcb2c7a8azvmz9";
-      type = "gem";
-    };
-    version = "0.8.8";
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
-  json_pure = {
-    groups = ["default"];
-    platforms = [];
-    source = {
-      remotes = ["https://rubygems.org"];
-      sha256 = "13b4dminf6znfwvj8d61w6dar9zrxnndrmiig19adbliv0haxmlr";
-      type = "gem";
-    };
-    version = "2.7.2";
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
index 150c5785dcc0..a29b97d8e97b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4444,8 +4444,6 @@ with pkgs;
     gflags = null; # only required for examples/tests
   };
 
-  cbor-diag = callPackage ../development/tools/cbor-diag { };
-
   cassowary = callPackage ../tools/networking/cassowary { };
 
   croc = callPackage ../tools/networking/croc { };
