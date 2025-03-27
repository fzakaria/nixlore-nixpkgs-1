From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] localized: Migrate more packages to by-name
Date: Thu, 27 Mar 2025 22:38:57 +0000
Message-ID: <393850.patch.c31d99decc20@nixpkgs.nixlore.dev>
In-Reply-To: <393850@nixpkgs.nixlore.dev>
References: <393850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393850/commits/c31d99decc2083d830100871a26681bfb1324465
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/md/mdl/Gemfile                   |   3 +
 pkgs/by-name/md/mdl/Gemfile.lock              |  32 +++++
 pkgs/by-name/md/mdl/gemset.nix                | 114 ++++++++++++++++++
 pkgs/by-name/md/mdl/package.nix               |  26 ++++
 pkgs/by-name/on/one_gadget/Gemfile            |   2 +
 pkgs/by-name/on/one_gadget/Gemfile.lock       |  17 +++
 pkgs/by-name/on/one_gadget/gemset.nix         |  34 ++++++
 pkgs/by-name/on/one_gadget/package.nix        |  33 +++++
 pkgs/by-name/pa/patchelf/package.nix          |  42 +++++++
 pkgs/by-name/pa/patchelf/setup-hook.sh        |  20 +++
 pkgs/by-name/pa/patchelf/unstable.nix         |  41 +++++++
 pkgs/development/tools/misc/mdl/Gemfile       |   3 -
 pkgs/development/tools/misc/mdl/Gemfile.lock  |  32 -----
 pkgs/development/tools/misc/mdl/default.nix   |  26 ----
 pkgs/development/tools/misc/mdl/gemset.nix    | 114 ------------------
 .../development/tools/misc/one_gadget/Gemfile |   2 -
 .../tools/misc/one_gadget/Gemfile.lock        |  17 ---
 .../tools/misc/one_gadget/default.nix         |  33 -----
 .../tools/misc/one_gadget/gemset.nix          |  34 ------
 .../tools/misc/patchelf/default.nix           |  42 -------
 .../tools/misc/patchelf/setup-hook.sh         |  20 ---
 .../tools/misc/patchelf/unstable.nix          |  41 -------
 pkgs/top-level/all-packages.nix               |   8 +-
 23 files changed, 365 insertions(+), 371 deletions(-)
 create mode 100644 pkgs/by-name/md/mdl/Gemfile
 create mode 100644 pkgs/by-name/md/mdl/Gemfile.lock
 create mode 100644 pkgs/by-name/md/mdl/gemset.nix
 create mode 100644 pkgs/by-name/md/mdl/package.nix
 create mode 100644 pkgs/by-name/on/one_gadget/Gemfile
 create mode 100644 pkgs/by-name/on/one_gadget/Gemfile.lock
 create mode 100644 pkgs/by-name/on/one_gadget/gemset.nix
 create mode 100644 pkgs/by-name/on/one_gadget/package.nix
 create mode 100644 pkgs/by-name/pa/patchelf/package.nix
 create mode 100644 pkgs/by-name/pa/patchelf/setup-hook.sh
 create mode 100644 pkgs/by-name/pa/patchelf/unstable.nix
 delete mode 100644 pkgs/development/tools/misc/mdl/Gemfile
 delete mode 100644 pkgs/development/tools/misc/mdl/Gemfile.lock
 delete mode 100644 pkgs/development/tools/misc/mdl/default.nix
 delete mode 100644 pkgs/development/tools/misc/mdl/gemset.nix
 delete mode 100644 pkgs/development/tools/misc/one_gadget/Gemfile
 delete mode 100644 pkgs/development/tools/misc/one_gadget/Gemfile.lock
 delete mode 100644 pkgs/development/tools/misc/one_gadget/default.nix
 delete mode 100644 pkgs/development/tools/misc/one_gadget/gemset.nix
 delete mode 100644 pkgs/development/tools/misc/patchelf/default.nix
 delete mode 100644 pkgs/development/tools/misc/patchelf/setup-hook.sh
 delete mode 100644 pkgs/development/tools/misc/patchelf/unstable.nix

diff --git a/pkgs/by-name/md/mdl/Gemfile b/pkgs/by-name/md/mdl/Gemfile
new file mode 100644
index 000000000000..15b33c53a653
--- /dev/null
+++ b/pkgs/by-name/md/mdl/Gemfile
@@ -0,0 +1,3 @@
+source "https://rubygems.org"
+
+gem "mdl"
diff --git a/pkgs/by-name/md/mdl/Gemfile.lock b/pkgs/by-name/md/mdl/Gemfile.lock
new file mode 100644
index 000000000000..0e01c85002b4
--- /dev/null
+++ b/pkgs/by-name/md/mdl/Gemfile.lock
@@ -0,0 +1,32 @@
+GEM
+  remote: https://rubygems.org/
+  specs:
+    chef-utils (18.1.0)
+      concurrent-ruby
+    concurrent-ruby (1.2.0)
+    kramdown (2.4.0)
+      rexml
+    kramdown-parser-gfm (1.1.0)
+      kramdown (~> 2.0)
+    mdl (0.13.0)
+      kramdown (~> 2.3)
+      kramdown-parser-gfm (~> 1.1)
+      mixlib-cli (~> 2.1, >= 2.1.1)
+      mixlib-config (>= 2.2.1, < 4)
+      mixlib-shellout
+    mixlib-cli (2.1.8)
+    mixlib-config (3.0.27)
+      tomlrb
+    mixlib-shellout (3.2.7)
+      chef-utils
+    rexml (3.2.5)
+    tomlrb (2.0.3)
+
+PLATFORMS
+  ruby
+
+DEPENDENCIES
+  mdl
+
+BUNDLED WITH
+   2.4.6
diff --git a/pkgs/by-name/md/mdl/gemset.nix b/pkgs/by-name/md/mdl/gemset.nix
new file mode 100644
index 000000000000..91f6ba380735
--- /dev/null
+++ b/pkgs/by-name/md/mdl/gemset.nix
@@ -0,0 +1,114 @@
+{
+  chef-utils = {
+    dependencies = [ "concurrent-ruby" ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0ckbnra3cs71syrvfhgcrg1icqxh6pj21by2f9sy6r6kbr19g4w3";
+      type = "gem";
+    };
+    version = "18.1.0";
+  };
+  concurrent-ruby = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1qnsflsbjj38im8xq35g0vihlz96h09wjn2dad5g543l3vvrkrx5";
+      type = "gem";
+    };
+    version = "1.2.0";
+  };
+  kramdown = {
+    dependencies = [ "rexml" ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1ic14hdcqxn821dvzki99zhmcy130yhv5fqfffkcf87asv5mnbmn";
+      type = "gem";
+    };
+    version = "2.4.0";
+  };
+  kramdown-parser-gfm = {
+    dependencies = [ "kramdown" ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0a8pb3v951f4x7h968rqfsa19c8arz21zw1vaj42jza22rap8fgv";
+      type = "gem";
+    };
+    version = "1.1.0";
+  };
+  mdl = {
+    dependencies = [
+      "kramdown"
+      "kramdown-parser-gfm"
+      "mixlib-cli"
+      "mixlib-config"
+      "mixlib-shellout"
+    ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1a463jx8v4a3lgmmfalq73c337d66hc21q4vnfar1qf4lhk5wyi0";
+      type = "gem";
+    };
+    version = "0.13.0";
+  };
+  mixlib-cli = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1ydxlfgd7nnj3rp1y70k4yk96xz5cywldjii2zbnw3sq9pippwp6";
+      type = "gem";
+    };
+    version = "2.1.8";
+  };
+  mixlib-config = {
+    dependencies = [ "tomlrb" ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0j0122lv2qgccl61njqi0pj6sp6nb85y07gcmw16bwg4k0c8nx6p";
+      type = "gem";
+    };
+    version = "3.0.27";
+  };
+  mixlib-shellout = {
+    dependencies = [ "chef-utils" ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0zkwg76y96nkh1mv0k92ybq46cr06v1wmic16129ls3yqzwx3xj6";
+      type = "gem";
+    };
+    version = "3.2.7";
+  };
+  rexml = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "08ximcyfjy94pm1rhcx04ny1vx2sk0x4y185gzn86yfsbzwkng53";
+      type = "gem";
+    };
+    version = "3.2.5";
+  };
+  tomlrb = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1xyl2nlfm39lklyaf0p7zj9psr60jvrlyfh26hrpk7wi4k7nlwy2";
+      type = "gem";
+    };
+    version = "2.0.3";
+  };
+}
diff --git a/pkgs/by-name/md/mdl/package.nix b/pkgs/by-name/md/mdl/package.nix
new file mode 100644
index 000000000000..77720c8435d6
--- /dev/null
+++ b/pkgs/by-name/md/mdl/package.nix
@@ -0,0 +1,26 @@
+{
+  lib,
+  bundlerApp,
+  bundlerUpdateScript,
+}:
+
+bundlerApp {
+  pname = "mdl";
+  gemdir = ./.;
+  exes = [ "mdl" ];
+
+  passthru.updateScript = bundlerUpdateScript "mdl";
+
+  meta = with lib; {
+    description = "Tool to check markdown files and flag style issues";
+    homepage = "https://github.com/markdownlint/markdownlint";
+    license = licenses.mit;
+    maintainers = with maintainers; [
+      gerschtli
+      manveru
+      nicknovitski
+      totoroot
+    ];
+    platforms = platforms.all;
+  };
+}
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
diff --git a/pkgs/by-name/pa/patchelf/package.nix b/pkgs/by-name/pa/patchelf/package.nix
new file mode 100644
index 000000000000..7b65465a2b10
--- /dev/null
+++ b/pkgs/by-name/pa/patchelf/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+}:
+
+# Note: this package is used for bootstrapping fetchurl, and thus
+# cannot use fetchpatch! All mutable patches (generated by GitHub or
+# cgit) that are needed here should be included directly in Nixpkgs as
+# files.
+
+stdenv.mkDerivation rec {
+  pname = "patchelf";
+  version = "0.15.0";
+
+  src = fetchurl {
+    url = "https://github.com/NixOS/${pname}/releases/download/${version}/${pname}-${version}.tar.bz2";
+    sha256 = "sha256-9ANtPuTY4ijewb7/8PbkbYpA6eVw4AaOOdd+YuLIvcI=";
+  };
+
+  strictDeps = true;
+
+  setupHook = [ ./setup-hook.sh ];
+
+  enableParallelBuilding = true;
+
+  # fails 8 out of 24 tests, problems when loading libc.so.6
+  doCheck =
+    stdenv.name == "stdenv-linux"
+    # test scripts require unprefixed bintools binaries
+    # https://github.com/NixOS/patchelf/issues/417
+    && stdenv.cc.targetPrefix == "";
+
+  meta = with lib; {
+    homepage = "https://github.com/NixOS/patchelf";
+    license = licenses.gpl3Plus;
+    description = "Small utility to modify the dynamic linker and RPATH of ELF executables";
+    mainProgram = "patchelf";
+    maintainers = [ ];
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/by-name/pa/patchelf/setup-hook.sh b/pkgs/by-name/pa/patchelf/setup-hook.sh
new file mode 100644
index 000000000000..8f010a3f4d0b
--- /dev/null
+++ b/pkgs/by-name/pa/patchelf/setup-hook.sh
@@ -0,0 +1,20 @@
+# This setup hook calls patchelf to automatically remove unneeded
+# directories from the RPATH of every library or executable in every
+# output.
+
+fixupOutputHooks+=('if [ -z "${dontPatchELF-}" ]; then patchELF "$prefix"; fi')
+
+patchELF() {
+    local dir="$1"
+    [ -e "$dir" ] || return 0
+
+    echo "shrinking RPATHs of ELF executables and libraries in $dir"
+
+    local i
+    while IFS= read -r -d $'\0' i; do
+        if [[ "$i" =~ .build-id ]]; then continue; fi
+        if ! isELF "$i"; then continue; fi
+        echo "shrinking $i"
+        patchelf --shrink-rpath "$i" || true
+    done < <(find "$dir" -type f -print0)
+}
diff --git a/pkgs/by-name/pa/patchelf/unstable.nix b/pkgs/by-name/pa/patchelf/unstable.nix
new file mode 100644
index 000000000000..bff17724301e
--- /dev/null
+++ b/pkgs/by-name/pa/patchelf/unstable.nix
@@ -0,0 +1,41 @@
+{ lib, stdenv, autoreconfHook, fetchFromGitHub, unstableGitUpdater }:
+
+stdenv.mkDerivation {
+  pname = "patchelf";
+  version = "0.18.0-unstable-2025-02-15";
+
+  src = fetchFromGitHub {
+    owner = "NixOS";
+    repo = "patchelf";
+    rev = "523f401584d9584e76c9c77004e7abeb9e6c4551";
+    sha256 = "sha256-KYFHARMXv4cXJezf41enxmU8MX1RWP4L2E7Ueq6mtRM=";
+  };
+
+  # Drop test that fails on musl (?)
+  postPatch = lib.optionalString stdenv.hostPlatform.isMusl ''
+    substituteInPlace tests/Makefile.am \
+      --replace "set-rpath-library.sh" ""
+  '';
+
+  setupHook = [ ./setup-hook.sh ];
+
+  nativeBuildInputs = [ autoreconfHook ];
+  buildInputs = [ ];
+
+  doCheck = !stdenv.hostPlatform.isDarwin;
+
+  passthru = {
+    updateScript = unstableGitUpdater {
+      url = "https://github.com/NixOS/patchelf.git";
+    };
+  };
+
+  meta = with lib; {
+    homepage = "https://github.com/NixOS/patchelf";
+    license = licenses.gpl3;
+    description = "Small utility to modify the dynamic linker and RPATH of ELF executables";
+    mainProgram = "patchelf";
+    maintainers = [ ];
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/development/tools/misc/mdl/Gemfile b/pkgs/development/tools/misc/mdl/Gemfile
deleted file mode 100644
index 15b33c53a653..000000000000
--- a/pkgs/development/tools/misc/mdl/Gemfile
+++ /dev/null
@@ -1,3 +0,0 @@
-source "https://rubygems.org"
-
-gem "mdl"
diff --git a/pkgs/development/tools/misc/mdl/Gemfile.lock b/pkgs/development/tools/misc/mdl/Gemfile.lock
deleted file mode 100644
index 0e01c85002b4..000000000000
--- a/pkgs/development/tools/misc/mdl/Gemfile.lock
+++ /dev/null
@@ -1,32 +0,0 @@
-GEM
-  remote: https://rubygems.org/
-  specs:
-    chef-utils (18.1.0)
-      concurrent-ruby
-    concurrent-ruby (1.2.0)
-    kramdown (2.4.0)
-      rexml
-    kramdown-parser-gfm (1.1.0)
-      kramdown (~> 2.0)
-    mdl (0.13.0)
-      kramdown (~> 2.3)
-      kramdown-parser-gfm (~> 1.1)
-      mixlib-cli (~> 2.1, >= 2.1.1)
-      mixlib-config (>= 2.2.1, < 4)
-      mixlib-shellout
-    mixlib-cli (2.1.8)
-    mixlib-config (3.0.27)
-      tomlrb
-    mixlib-shellout (3.2.7)
-      chef-utils
-    rexml (3.2.5)
-    tomlrb (2.0.3)
-
-PLATFORMS
-  ruby
-
-DEPENDENCIES
-  mdl
-
-BUNDLED WITH
-   2.4.6
diff --git a/pkgs/development/tools/misc/mdl/default.nix b/pkgs/development/tools/misc/mdl/default.nix
deleted file mode 100644
index 77720c8435d6..000000000000
--- a/pkgs/development/tools/misc/mdl/default.nix
+++ /dev/null
@@ -1,26 +0,0 @@
-{
-  lib,
-  bundlerApp,
-  bundlerUpdateScript,
-}:
-
-bundlerApp {
-  pname = "mdl";
-  gemdir = ./.;
-  exes = [ "mdl" ];
-
-  passthru.updateScript = bundlerUpdateScript "mdl";
-
-  meta = with lib; {
-    description = "Tool to check markdown files and flag style issues";
-    homepage = "https://github.com/markdownlint/markdownlint";
-    license = licenses.mit;
-    maintainers = with maintainers; [
-      gerschtli
-      manveru
-      nicknovitski
-      totoroot
-    ];
-    platforms = platforms.all;
-  };
-}
diff --git a/pkgs/development/tools/misc/mdl/gemset.nix b/pkgs/development/tools/misc/mdl/gemset.nix
deleted file mode 100644
index 91f6ba380735..000000000000
--- a/pkgs/development/tools/misc/mdl/gemset.nix
+++ /dev/null
@@ -1,114 +0,0 @@
-{
-  chef-utils = {
-    dependencies = [ "concurrent-ruby" ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0ckbnra3cs71syrvfhgcrg1icqxh6pj21by2f9sy6r6kbr19g4w3";
-      type = "gem";
-    };
-    version = "18.1.0";
-  };
-  concurrent-ruby = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "1qnsflsbjj38im8xq35g0vihlz96h09wjn2dad5g543l3vvrkrx5";
-      type = "gem";
-    };
-    version = "1.2.0";
-  };
-  kramdown = {
-    dependencies = [ "rexml" ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "1ic14hdcqxn821dvzki99zhmcy130yhv5fqfffkcf87asv5mnbmn";
-      type = "gem";
-    };
-    version = "2.4.0";
-  };
-  kramdown-parser-gfm = {
-    dependencies = [ "kramdown" ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0a8pb3v951f4x7h968rqfsa19c8arz21zw1vaj42jza22rap8fgv";
-      type = "gem";
-    };
-    version = "1.1.0";
-  };
-  mdl = {
-    dependencies = [
-      "kramdown"
-      "kramdown-parser-gfm"
-      "mixlib-cli"
-      "mixlib-config"
-      "mixlib-shellout"
-    ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "1a463jx8v4a3lgmmfalq73c337d66hc21q4vnfar1qf4lhk5wyi0";
-      type = "gem";
-    };
-    version = "0.13.0";
-  };
-  mixlib-cli = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "1ydxlfgd7nnj3rp1y70k4yk96xz5cywldjii2zbnw3sq9pippwp6";
-      type = "gem";
-    };
-    version = "2.1.8";
-  };
-  mixlib-config = {
-    dependencies = [ "tomlrb" ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0j0122lv2qgccl61njqi0pj6sp6nb85y07gcmw16bwg4k0c8nx6p";
-      type = "gem";
-    };
-    version = "3.0.27";
-  };
-  mixlib-shellout = {
-    dependencies = [ "chef-utils" ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0zkwg76y96nkh1mv0k92ybq46cr06v1wmic16129ls3yqzwx3xj6";
-      type = "gem";
-    };
-    version = "3.2.7";
-  };
-  rexml = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "08ximcyfjy94pm1rhcx04ny1vx2sk0x4y185gzn86yfsbzwkng53";
-      type = "gem";
-    };
-    version = "3.2.5";
-  };
-  tomlrb = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "1xyl2nlfm39lklyaf0p7zj9psr60jvrlyfh26hrpk7wi4k7nlwy2";
-      type = "gem";
-    };
-    version = "2.0.3";
-  };
-}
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
diff --git a/pkgs/development/tools/misc/patchelf/default.nix b/pkgs/development/tools/misc/patchelf/default.nix
deleted file mode 100644
index 7b65465a2b10..000000000000
--- a/pkgs/development/tools/misc/patchelf/default.nix
+++ /dev/null
@@ -1,42 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-}:
-
-# Note: this package is used for bootstrapping fetchurl, and thus
-# cannot use fetchpatch! All mutable patches (generated by GitHub or
-# cgit) that are needed here should be included directly in Nixpkgs as
-# files.
-
-stdenv.mkDerivation rec {
-  pname = "patchelf";
-  version = "0.15.0";
-
-  src = fetchurl {
-    url = "https://github.com/NixOS/${pname}/releases/download/${version}/${pname}-${version}.tar.bz2";
-    sha256 = "sha256-9ANtPuTY4ijewb7/8PbkbYpA6eVw4AaOOdd+YuLIvcI=";
-  };
-
-  strictDeps = true;
-
-  setupHook = [ ./setup-hook.sh ];
-
-  enableParallelBuilding = true;
-
-  # fails 8 out of 24 tests, problems when loading libc.so.6
-  doCheck =
-    stdenv.name == "stdenv-linux"
-    # test scripts require unprefixed bintools binaries
-    # https://github.com/NixOS/patchelf/issues/417
-    && stdenv.cc.targetPrefix == "";
-
-  meta = with lib; {
-    homepage = "https://github.com/NixOS/patchelf";
-    license = licenses.gpl3Plus;
-    description = "Small utility to modify the dynamic linker and RPATH of ELF executables";
-    mainProgram = "patchelf";
-    maintainers = [ ];
-    platforms = platforms.all;
-  };
-}
diff --git a/pkgs/development/tools/misc/patchelf/setup-hook.sh b/pkgs/development/tools/misc/patchelf/setup-hook.sh
deleted file mode 100644
index 8f010a3f4d0b..000000000000
--- a/pkgs/development/tools/misc/patchelf/setup-hook.sh
+++ /dev/null
@@ -1,20 +0,0 @@
-# This setup hook calls patchelf to automatically remove unneeded
-# directories from the RPATH of every library or executable in every
-# output.
-
-fixupOutputHooks+=('if [ -z "${dontPatchELF-}" ]; then patchELF "$prefix"; fi')
-
-patchELF() {
-    local dir="$1"
-    [ -e "$dir" ] || return 0
-
-    echo "shrinking RPATHs of ELF executables and libraries in $dir"
-
-    local i
-    while IFS= read -r -d $'\0' i; do
-        if [[ "$i" =~ .build-id ]]; then continue; fi
-        if ! isELF "$i"; then continue; fi
-        echo "shrinking $i"
-        patchelf --shrink-rpath "$i" || true
-    done < <(find "$dir" -type f -print0)
-}
diff --git a/pkgs/development/tools/misc/patchelf/unstable.nix b/pkgs/development/tools/misc/patchelf/unstable.nix
deleted file mode 100644
index bff17724301e..000000000000
--- a/pkgs/development/tools/misc/patchelf/unstable.nix
+++ /dev/null
@@ -1,41 +0,0 @@
-{ lib, stdenv, autoreconfHook, fetchFromGitHub, unstableGitUpdater }:
-
-stdenv.mkDerivation {
-  pname = "patchelf";
-  version = "0.18.0-unstable-2025-02-15";
-
-  src = fetchFromGitHub {
-    owner = "NixOS";
-    repo = "patchelf";
-    rev = "523f401584d9584e76c9c77004e7abeb9e6c4551";
-    sha256 = "sha256-KYFHARMXv4cXJezf41enxmU8MX1RWP4L2E7Ueq6mtRM=";
-  };
-
-  # Drop test that fails on musl (?)
-  postPatch = lib.optionalString stdenv.hostPlatform.isMusl ''
-    substituteInPlace tests/Makefile.am \
-      --replace "set-rpath-library.sh" ""
-  '';
-
-  setupHook = [ ./setup-hook.sh ];
-
-  nativeBuildInputs = [ autoreconfHook ];
-  buildInputs = [ ];
-
-  doCheck = !stdenv.hostPlatform.isDarwin;
-
-  passthru = {
-    updateScript = unstableGitUpdater {
-      url = "https://github.com/NixOS/patchelf.git";
-    };
-  };
-
-  meta = with lib; {
-    homepage = "https://github.com/NixOS/patchelf";
-    license = licenses.gpl3;
-    description = "Small utility to modify the dynamic linker and RPATH of ELF executables";
-    mainProgram = "patchelf";
-    maintainers = [ ];
-    platforms = platforms.all;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6a5dc5d9c62c..6901f03428e8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7782,8 +7782,6 @@ with pkgs;
 
   mavproxy = python3Packages.callPackage ../applications/science/robotics/mavproxy { };
 
-  mdl = callPackage ../development/tools/misc/mdl { };
-
   meraki-cli = python3Packages.callPackage ../tools/admin/meraki-cli { };
 
   python-matter-server = with python3Packages; toPythonApplication (
@@ -7868,9 +7866,7 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) Security;
   };
 
-  patchelf = callPackage ../development/tools/misc/patchelf { };
-
-  patchelfUnstable = lowPrio (callPackage ../development/tools/misc/patchelf/unstable.nix { });
+  patchelfUnstable = lowPrio (callPackage ../by-name/pa/patchelf/unstable.nix { });
 
   pgcli = with pkgs.python3Packages; toPythonApplication pgcli;
 
@@ -9774,8 +9770,6 @@ with pkgs;
 
   ogre = ogre_14;
 
-  one_gadget = callPackage ../development/tools/misc/one_gadget { };
-
   oneDNN = callPackage ../development/libraries/oneDNN { };
 
   oneDNN_2 = callPackage ../development/libraries/oneDNN/2.nix { };
