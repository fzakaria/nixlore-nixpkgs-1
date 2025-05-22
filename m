From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] zsteg: Migrate to by-name
Date: Thu, 22 May 2025 20:01:58 +0000
Message-ID: <409875.patch.001f99b21ff5@nixpkgs.nixlore.dev>
In-Reply-To: <409875@nixpkgs.nixlore.dev>
References: <409875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409875/commits/001f99b21ff5139e64b6c378981046106010eb00
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zs/zsteg/Gemfile          |  2 +
 pkgs/by-name/zs/zsteg/Gemfile.lock     | 25 ++++++++
 pkgs/by-name/zs/zsteg/gemset.nix       | 82 ++++++++++++++++++++++++++
 pkgs/by-name/zs/zsteg/package.nix      | 20 +++++++
 pkgs/tools/security/zsteg/Gemfile      |  2 -
 pkgs/tools/security/zsteg/Gemfile.lock | 25 --------
 pkgs/tools/security/zsteg/default.nix  | 20 -------
 pkgs/tools/security/zsteg/gemset.nix   | 82 --------------------------
 pkgs/top-level/all-packages.nix        |  2 -
 9 files changed, 129 insertions(+), 131 deletions(-)
 create mode 100644 pkgs/by-name/zs/zsteg/Gemfile
 create mode 100644 pkgs/by-name/zs/zsteg/Gemfile.lock
 create mode 100644 pkgs/by-name/zs/zsteg/gemset.nix
 create mode 100644 pkgs/by-name/zs/zsteg/package.nix
 delete mode 100644 pkgs/tools/security/zsteg/Gemfile
 delete mode 100644 pkgs/tools/security/zsteg/Gemfile.lock
 delete mode 100644 pkgs/tools/security/zsteg/default.nix
 delete mode 100644 pkgs/tools/security/zsteg/gemset.nix

diff --git a/pkgs/by-name/zs/zsteg/Gemfile b/pkgs/by-name/zs/zsteg/Gemfile
new file mode 100644
index 000000000000..814e5fe8ad4e
--- /dev/null
+++ b/pkgs/by-name/zs/zsteg/Gemfile
@@ -0,0 +1,2 @@
+source 'https://rubygems.org'
+gem 'zsteg'
diff --git a/pkgs/by-name/zs/zsteg/Gemfile.lock b/pkgs/by-name/zs/zsteg/Gemfile.lock
new file mode 100644
index 000000000000..0cd593f60a0f
--- /dev/null
+++ b/pkgs/by-name/zs/zsteg/Gemfile.lock
@@ -0,0 +1,25 @@
+GEM
+  remote: https://rubygems.org/
+  specs:
+    forwardable (1.3.3)
+    iostruct (0.0.5)
+    prime (0.1.2)
+      forwardable
+      singleton
+    rainbow (3.1.1)
+    singleton (0.2.0)
+    zpng (0.4.5)
+      rainbow (~> 3.1.1)
+    zsteg (0.2.13)
+      iostruct (>= 0.0.5)
+      prime
+      zpng (>= 0.4.5)
+
+PLATFORMS
+  ruby
+
+DEPENDENCIES
+  zsteg
+
+BUNDLED WITH
+   2.4.13
diff --git a/pkgs/by-name/zs/zsteg/gemset.nix b/pkgs/by-name/zs/zsteg/gemset.nix
new file mode 100644
index 000000000000..07dfcf016f01
--- /dev/null
+++ b/pkgs/by-name/zs/zsteg/gemset.nix
@@ -0,0 +1,82 @@
+{
+  forwardable = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1b5g1i3xdvmxxpq4qp0z4v78ivqnazz26w110fh4cvzsdayz8zgi";
+      type = "gem";
+    };
+    version = "1.3.3";
+  };
+  iostruct = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1z3vnb8mhzns3ybf78vlj5cy6lq4pyfm8n40kqba2s33xccs3kl0";
+      type = "gem";
+    };
+    version = "0.0.5";
+  };
+  prime = {
+    dependencies = [
+      "forwardable"
+      "singleton"
+    ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1973kz8lbck6ga5v42f55jk8b8pnbgwp9p67dl1xw15gvz55dsfl";
+      type = "gem";
+    };
+    version = "0.1.2";
+  };
+  rainbow = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0smwg4mii0fm38pyb5fddbmrdpifwv22zv3d3px2xx497am93503";
+      type = "gem";
+    };
+    version = "3.1.1";
+  };
+  singleton = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0qq54imvbksnckzf9hrq9bjzcdb0n8wfv6l5jc0di10n88277jx6";
+      type = "gem";
+    };
+    version = "0.2.0";
+  };
+  zpng = {
+    dependencies = [ "rainbow" ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0xyr7ipgls7wci1gnsz340idm69jls0gind0q4f63ccjwgzsfkqw";
+      type = "gem";
+    };
+    version = "0.4.5";
+  };
+  zsteg = {
+    dependencies = [
+      "iostruct"
+      "prime"
+      "zpng"
+    ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "128kbv9vsi288mj17zwvc45ijpzf3p116vk9kcvkz978hz0n6spm";
+      type = "gem";
+    };
+    version = "0.2.13";
+  };
+}
diff --git a/pkgs/by-name/zs/zsteg/package.nix b/pkgs/by-name/zs/zsteg/package.nix
new file mode 100644
index 000000000000..c078189f4f29
--- /dev/null
+++ b/pkgs/by-name/zs/zsteg/package.nix
@@ -0,0 +1,20 @@
+{ lib, bundlerApp }:
+
+bundlerApp {
+  pname = "zsteg";
+
+  gemdir = ./.;
+
+  exes = [ "zsteg" ];
+
+  meta = with lib; {
+    description = "Detect stegano-hidden data in PNG & BMP";
+    homepage = "http://zed.0xff.me/";
+    license = licenses.mit;
+    maintainers = with maintainers; [
+      applePrincess
+      h7x4
+    ];
+    mainProgram = "zsteg";
+  };
+}
diff --git a/pkgs/tools/security/zsteg/Gemfile b/pkgs/tools/security/zsteg/Gemfile
deleted file mode 100644
index 814e5fe8ad4e..000000000000
--- a/pkgs/tools/security/zsteg/Gemfile
+++ /dev/null
@@ -1,2 +0,0 @@
-source 'https://rubygems.org'
-gem 'zsteg'
diff --git a/pkgs/tools/security/zsteg/Gemfile.lock b/pkgs/tools/security/zsteg/Gemfile.lock
deleted file mode 100644
index 0cd593f60a0f..000000000000
--- a/pkgs/tools/security/zsteg/Gemfile.lock
+++ /dev/null
@@ -1,25 +0,0 @@
-GEM
-  remote: https://rubygems.org/
-  specs:
-    forwardable (1.3.3)
-    iostruct (0.0.5)
-    prime (0.1.2)
-      forwardable
-      singleton
-    rainbow (3.1.1)
-    singleton (0.2.0)
-    zpng (0.4.5)
-      rainbow (~> 3.1.1)
-    zsteg (0.2.13)
-      iostruct (>= 0.0.5)
-      prime
-      zpng (>= 0.4.5)
-
-PLATFORMS
-  ruby
-
-DEPENDENCIES
-  zsteg
-
-BUNDLED WITH
-   2.4.13
diff --git a/pkgs/tools/security/zsteg/default.nix b/pkgs/tools/security/zsteg/default.nix
deleted file mode 100644
index c078189f4f29..000000000000
--- a/pkgs/tools/security/zsteg/default.nix
+++ /dev/null
@@ -1,20 +0,0 @@
-{ lib, bundlerApp }:
-
-bundlerApp {
-  pname = "zsteg";
-
-  gemdir = ./.;
-
-  exes = [ "zsteg" ];
-
-  meta = with lib; {
-    description = "Detect stegano-hidden data in PNG & BMP";
-    homepage = "http://zed.0xff.me/";
-    license = licenses.mit;
-    maintainers = with maintainers; [
-      applePrincess
-      h7x4
-    ];
-    mainProgram = "zsteg";
-  };
-}
diff --git a/pkgs/tools/security/zsteg/gemset.nix b/pkgs/tools/security/zsteg/gemset.nix
deleted file mode 100644
index 07dfcf016f01..000000000000
--- a/pkgs/tools/security/zsteg/gemset.nix
+++ /dev/null
@@ -1,82 +0,0 @@
-{
-  forwardable = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "1b5g1i3xdvmxxpq4qp0z4v78ivqnazz26w110fh4cvzsdayz8zgi";
-      type = "gem";
-    };
-    version = "1.3.3";
-  };
-  iostruct = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "1z3vnb8mhzns3ybf78vlj5cy6lq4pyfm8n40kqba2s33xccs3kl0";
-      type = "gem";
-    };
-    version = "0.0.5";
-  };
-  prime = {
-    dependencies = [
-      "forwardable"
-      "singleton"
-    ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "1973kz8lbck6ga5v42f55jk8b8pnbgwp9p67dl1xw15gvz55dsfl";
-      type = "gem";
-    };
-    version = "0.1.2";
-  };
-  rainbow = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0smwg4mii0fm38pyb5fddbmrdpifwv22zv3d3px2xx497am93503";
-      type = "gem";
-    };
-    version = "3.1.1";
-  };
-  singleton = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0qq54imvbksnckzf9hrq9bjzcdb0n8wfv6l5jc0di10n88277jx6";
-      type = "gem";
-    };
-    version = "0.2.0";
-  };
-  zpng = {
-    dependencies = [ "rainbow" ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0xyr7ipgls7wci1gnsz340idm69jls0gind0q4f63ccjwgzsfkqw";
-      type = "gem";
-    };
-    version = "0.4.5";
-  };
-  zsteg = {
-    dependencies = [
-      "iostruct"
-      "prime"
-      "zpng"
-    ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "128kbv9vsi288mj17zwvc45ijpzf3p116vk9kcvkz978hz0n6spm";
-      type = "gem";
-    };
-    version = "0.2.13";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d8ed42c1930a..6dd81b012e7c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14662,8 +14662,6 @@ with pkgs;
 
   zotero_7 = pkgs.zotero;
 
-  zsteg = callPackage ../tools/security/zsteg { };
-
   zynaddsubfx = callPackage ../applications/audio/zynaddsubfx {
     guiModule = "zest";
     fftw = fftwSinglePrec;
