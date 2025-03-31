From: "amesgen" <amesgen@amesgen.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cddlc: init at 0.4.2
Date: Mon, 31 Mar 2025 11:05:21 +0000
Message-ID: <394873.patch.f146a418e659@nixpkgs.nixlore.dev>
In-Reply-To: <394873@nixpkgs.nixlore.dev>
References: <394873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394873/commits/f146a418e659abfe76c0b445cf10c62ac1030e4e
X-GitHub-Login: amesgen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cd/cddlc/Gemfile      |  2 ++
 pkgs/by-name/cd/cddlc/Gemfile.lock | 19 ++++++++++++
 pkgs/by-name/cd/cddlc/gemset.nix   | 47 ++++++++++++++++++++++++++++++
 pkgs/by-name/cd/cddlc/package.nix  | 24 +++++++++++++++
 4 files changed, 92 insertions(+)
 create mode 100644 pkgs/by-name/cd/cddlc/Gemfile
 create mode 100644 pkgs/by-name/cd/cddlc/Gemfile.lock
 create mode 100644 pkgs/by-name/cd/cddlc/gemset.nix
 create mode 100644 pkgs/by-name/cd/cddlc/package.nix

diff --git a/pkgs/by-name/cd/cddlc/Gemfile b/pkgs/by-name/cd/cddlc/Gemfile
new file mode 100644
index 000000000000..3cc0760bb2fc
--- /dev/null
+++ b/pkgs/by-name/cd/cddlc/Gemfile
@@ -0,0 +1,2 @@
+source 'https://rubygems.org'
+gem 'cddlc'
diff --git a/pkgs/by-name/cd/cddlc/Gemfile.lock b/pkgs/by-name/cd/cddlc/Gemfile.lock
new file mode 100644
index 000000000000..c3555056711f
--- /dev/null
+++ b/pkgs/by-name/cd/cddlc/Gemfile.lock
@@ -0,0 +1,19 @@
+GEM
+  remote: https://rubygems.org/
+  specs:
+    cddlc (0.4.2)
+      neatjson (~> 0.10)
+      treetop (~> 1)
+    neatjson (0.10.5)
+    polyglot (0.3.5)
+    treetop (1.6.14)
+      polyglot (~> 0.3)
+
+PLATFORMS
+  ruby
+
+DEPENDENCIES
+  cddlc
+
+BUNDLED WITH
+   2.6.9
diff --git a/pkgs/by-name/cd/cddlc/gemset.nix b/pkgs/by-name/cd/cddlc/gemset.nix
new file mode 100644
index 000000000000..997b4c7cabcf
--- /dev/null
+++ b/pkgs/by-name/cd/cddlc/gemset.nix
@@ -0,0 +1,47 @@
+{
+  cddlc = {
+    dependencies = [
+      "neatjson"
+      "treetop"
+    ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1s3fbgd5yqgji162zsmlwnva1v1r3zc1qiyv6im7karv5f08r8m3";
+      type = "gem";
+    };
+    version = "0.4.2";
+  };
+  neatjson = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0wm1lq8yl6rzysh3wg6fa55w5534k6ppiz0qb7jyvdy582mk5i0s";
+      type = "gem";
+    };
+    version = "0.10.5";
+  };
+  polyglot = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1bqnxwyip623d8pr29rg6m8r0hdg08fpr2yb74f46rn1wgsnxmjr";
+      type = "gem";
+    };
+    version = "0.3.5";
+  };
+  treetop = {
+    dependencies = [ "polyglot" ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1m5fqy7vq6y7bgxmw7jmk7y6pla83m16p7lb41lbqgg53j8x2cds";
+      type = "gem";
+    };
+    version = "1.6.14";
+  };
+}
diff --git a/pkgs/by-name/cd/cddlc/package.nix b/pkgs/by-name/cd/cddlc/package.nix
new file mode 100644
index 000000000000..e0054ba22ad6
--- /dev/null
+++ b/pkgs/by-name/cd/cddlc/package.nix
@@ -0,0 +1,24 @@
+{
+  lib,
+  bundlerApp,
+  bundlerUpdateScript,
+}:
+
+bundlerApp {
+  pname = "cddlc";
+
+  gemdir = ./.;
+
+  exes = [ "cddlc" ];
+
+  passthru.updateScript = bundlerUpdateScript "cddlc";
+
+  meta = {
+    description = "CDDL conversion utilities";
+    homepage = "https://github.com/cabo/cddlc";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ amesgen ];
+    platforms = lib.platforms.unix;
+    mainProgram = "cddlc";
+  };
+}
