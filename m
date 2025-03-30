From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] one_gadget: Migrate to by-name
Date: Sun, 30 Mar 2025 16:12:30 +0000
Message-ID: <394655.patch.74a4a3058cb6@nixpkgs.nixlore.dev>
In-Reply-To: <394655@nixpkgs.nixlore.dev>
References: <394655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394655/commits/74a4a3058cb6c5279a771349f4a2e71f4b192678
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/on/one_gadget/Gemfile            |  2 ++
 pkgs/by-name/on/one_gadget/Gemfile.lock       | 17 ++++++++++
 pkgs/by-name/on/one_gadget/gemset.nix         | 34 +++++++++++++++++++
 pkgs/by-name/on/one_gadget/package.nix        | 33 ++++++++++++++++++
 .../development/tools/misc/one_gadget/Gemfile |  2 --
 .../tools/misc/one_gadget/Gemfile.lock        | 17 ----------
 .../tools/misc/one_gadget/default.nix         | 33 ------------------
 .../tools/misc/one_gadget/gemset.nix          | 34 -------------------
 pkgs/top-level/all-packages.nix               |  2 --
 9 files changed, 86 insertions(+), 88 deletions(-)
 create mode 100644 pkgs/by-name/on/one_gadget/Gemfile
 create mode 100644 pkgs/by-name/on/one_gadget/Gemfile.lock
 create mode 100644 pkgs/by-name/on/one_gadget/gemset.nix
 create mode 100644 pkgs/by-name/on/one_gadget/package.nix
 delete mode 100644 pkgs/development/tools/misc/one_gadget/Gemfile
 delete mode 100644 pkgs/development/tools/misc/one_gadget/Gemfile.lock
 delete mode 100644 pkgs/development/tools/misc/one_gadget/default.nix
 delete mode 100644 pkgs/development/tools/misc/one_gadget/gemset.nix

diff --git a/pkgs/by-name/on/one_gadget/Gemfile b/pkgs/by-name/on/one_gadget/Gemfile
new file mode 100644
index 000000000000..bf4378d58ce2
--- /dev/null
+++ b/pkgs/by-name/on/one_gadget/Gemfile
@@ -0,0 +1,2 @@
+source 'https://rubygems.org'
+gem 'one_gadget'
diff --git a/pkgs/by-name/on/one_gadget/Gemfile.lock b/pkgs/by-name/on/one_gadget/Gemfile.lock
new file mode 100644
index 000000000000..0a62128d508d
--- /dev/null
+++ b/pkgs/by-name/on/one_gadget/Gemfile.lock
@@ -0,0 +1,17 @@
+GEM
+  remote: https://rubygems.org/
+  specs:
+    bindata (2.5.0)
+    elftools (1.1.3)
+      bindata (~> 2)
+    one_gadget (1.9.0)
+      elftools (>= 1.0.2, < 1.2.0)
+
+PLATFORMS
+  ruby
+
+DEPENDENCIES
+  one_gadget
+
+BUNDLED WITH
+   2.5.7
diff --git a/pkgs/by-name/on/one_gadget/gemset.nix b/pkgs/by-name/on/one_gadget/gemset.nix
new file mode 100644
index 000000000000..856aaa446cca
--- /dev/null
+++ b/pkgs/by-name/on/one_gadget/gemset.nix
@@ -0,0 +1,34 @@
+{
+  bindata = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "08r67nglsqnxrbn803szf5bdnqhchhq8kf2by94f37fcl65wpp19";
+      type = "gem";
+    };
+    version = "2.5.0";
+  };
+  elftools = {
+    dependencies = [ "bindata" ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0p96wj4sz3sfv9yxyl8z530554bkbf82vj24w6x7yf91qa1p8z6i";
+      type = "gem";
+    };
+    version = "1.1.3";
+  };
+  one_gadget = {
+    dependencies = [ "elftools" ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1j9478h929jm5hq2fs3v8y37a7y2hhpli90mbps7yvka4ykci7mw";
+      type = "gem";
+    };
+    version = "1.9.0";
+  };
+}
diff --git a/pkgs/by-name/on/one_gadget/package.nix b/pkgs/by-name/on/one_gadget/package.nix
new file mode 100644
index 000000000000..d03d231e3744
--- /dev/null
+++ b/pkgs/by-name/on/one_gadget/package.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  binutils,
+  bundlerApp,
+  bundlerUpdateScript,
+  makeWrapper,
+}:
+
+bundlerApp {
+  pname = "one_gadget";
+  gemdir = ./.;
+  exes = [ "one_gadget" ];
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  postBuild = ''
+    wrapProgram $out/bin/one_gadget --prefix PATH : ${binutils}/bin
+  '';
+
+  passthru.updateScript = bundlerUpdateScript "one_gadget";
+
+  meta = with lib; {
+    description = "Best tool for finding one gadget RCE in libc.so.6";
+    homepage = "https://github.com/david942j/one_gadget";
+    license = licenses.mit;
+    maintainers = with maintainers; [
+      artemist
+      nicknovitski
+    ];
+    mainProgram = "one_gadget";
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/development/tools/misc/one_gadget/Gemfile b/pkgs/development/tools/misc/one_gadget/Gemfile
deleted file mode 100644
index bf4378d58ce2..000000000000
--- a/pkgs/development/tools/misc/one_gadget/Gemfile
+++ /dev/null
@@ -1,2 +0,0 @@
-source 'https://rubygems.org'
-gem 'one_gadget'
diff --git a/pkgs/development/tools/misc/one_gadget/Gemfile.lock b/pkgs/development/tools/misc/one_gadget/Gemfile.lock
deleted file mode 100644
index 0a62128d508d..000000000000
--- a/pkgs/development/tools/misc/one_gadget/Gemfile.lock
+++ /dev/null
@@ -1,17 +0,0 @@
-GEM
-  remote: https://rubygems.org/
-  specs:
-    bindata (2.5.0)
-    elftools (1.1.3)
-      bindata (~> 2)
-    one_gadget (1.9.0)
-      elftools (>= 1.0.2, < 1.2.0)
-
-PLATFORMS
-  ruby
-
-DEPENDENCIES
-  one_gadget
-
-BUNDLED WITH
-   2.5.7
diff --git a/pkgs/development/tools/misc/one_gadget/default.nix b/pkgs/development/tools/misc/one_gadget/default.nix
deleted file mode 100644
index d03d231e3744..000000000000
--- a/pkgs/development/tools/misc/one_gadget/default.nix
+++ /dev/null
@@ -1,33 +0,0 @@
-{
-  lib,
-  binutils,
-  bundlerApp,
-  bundlerUpdateScript,
-  makeWrapper,
-}:
-
-bundlerApp {
-  pname = "one_gadget";
-  gemdir = ./.;
-  exes = [ "one_gadget" ];
-
-  nativeBuildInputs = [ makeWrapper ];
-
-  postBuild = ''
-    wrapProgram $out/bin/one_gadget --prefix PATH : ${binutils}/bin
-  '';
-
-  passthru.updateScript = bundlerUpdateScript "one_gadget";
-
-  meta = with lib; {
-    description = "Best tool for finding one gadget RCE in libc.so.6";
-    homepage = "https://github.com/david942j/one_gadget";
-    license = licenses.mit;
-    maintainers = with maintainers; [
-      artemist
-      nicknovitski
-    ];
-    mainProgram = "one_gadget";
-    platforms = platforms.unix;
-  };
-}
diff --git a/pkgs/development/tools/misc/one_gadget/gemset.nix b/pkgs/development/tools/misc/one_gadget/gemset.nix
deleted file mode 100644
index 856aaa446cca..000000000000
--- a/pkgs/development/tools/misc/one_gadget/gemset.nix
+++ /dev/null
@@ -1,34 +0,0 @@
-{
-  bindata = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "08r67nglsqnxrbn803szf5bdnqhchhq8kf2by94f37fcl65wpp19";
-      type = "gem";
-    };
-    version = "2.5.0";
-  };
-  elftools = {
-    dependencies = [ "bindata" ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0p96wj4sz3sfv9yxyl8z530554bkbf82vj24w6x7yf91qa1p8z6i";
-      type = "gem";
-    };
-    version = "1.1.3";
-  };
-  one_gadget = {
-    dependencies = [ "elftools" ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "1j9478h929jm5hq2fs3v8y37a7y2hhpli90mbps7yvka4ykci7mw";
-      type = "gem";
-    };
-    version = "1.9.0";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c1380301c9be..c9419282a550 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9763,8 +9763,6 @@ with pkgs;
 
   ogre = ogre_14;
 
-  one_gadget = callPackage ../development/tools/misc/one_gadget { };
-
   openalSoft = callPackage ../development/libraries/openal-soft {
     inherit (darwin.apple_sdk.frameworks) CoreServices AudioUnit AudioToolbox;
   };
