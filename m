From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/17] mpdcron: move to by-name
Date: Thu, 21 Nov 2024 08:48:35 +0000
Message-ID: <357828.patch.687fa135815c@nixpkgs.nixlore.dev>
In-Reply-To: <357828@nixpkgs.nixlore.dev>
References: <357828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357828/commits/687fa135815cda7e95c69fa81cf80d5f6325aa32
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mp/mpdcron/Gemfile               |  2 +
 pkgs/by-name/mp/mpdcron/Gemfile.lock          | 15 +++++
 ...fix-canonicalize-conflict-with-glibc.patch | 22 +++++++
 pkgs/by-name/mp/mpdcron/gemset.nix            | 36 +++++++++++
 pkgs/by-name/mp/mpdcron/package.nix           | 62 +++++++++++++++++++
 pkgs/tools/audio/mpdcron/Gemfile              |  2 -
 pkgs/tools/audio/mpdcron/Gemfile.lock         | 15 -----
 pkgs/tools/audio/mpdcron/default.nix          | 62 -------------------
 ...fix-canonicalize-conflict-with-glibc.patch | 22 -------
 pkgs/tools/audio/mpdcron/gemset.nix           | 36 -----------
 pkgs/top-level/all-packages.nix               |  2 -
 11 files changed, 137 insertions(+), 139 deletions(-)
 create mode 100644 pkgs/by-name/mp/mpdcron/Gemfile
 create mode 100644 pkgs/by-name/mp/mpdcron/Gemfile.lock
 create mode 100644 pkgs/by-name/mp/mpdcron/fix-canonicalize-conflict-with-glibc.patch
 create mode 100644 pkgs/by-name/mp/mpdcron/gemset.nix
 create mode 100644 pkgs/by-name/mp/mpdcron/package.nix
 delete mode 100644 pkgs/tools/audio/mpdcron/Gemfile
 delete mode 100644 pkgs/tools/audio/mpdcron/Gemfile.lock
 delete mode 100644 pkgs/tools/audio/mpdcron/default.nix
 delete mode 100644 pkgs/tools/audio/mpdcron/fix-canonicalize-conflict-with-glibc.patch
 delete mode 100644 pkgs/tools/audio/mpdcron/gemset.nix

diff --git a/pkgs/by-name/mp/mpdcron/Gemfile b/pkgs/by-name/mp/mpdcron/Gemfile
new file mode 100644
index 000000000000..e0814bc4ddab
--- /dev/null
+++ b/pkgs/by-name/mp/mpdcron/Gemfile
@@ -0,0 +1,2 @@
+source "https://rubygems.org"
+gem "nokogiri"
diff --git a/pkgs/by-name/mp/mpdcron/Gemfile.lock b/pkgs/by-name/mp/mpdcron/Gemfile.lock
new file mode 100644
index 000000000000..603a9cfdafb1
--- /dev/null
+++ b/pkgs/by-name/mp/mpdcron/Gemfile.lock
@@ -0,0 +1,15 @@
+GEM
+  remote: https://rubygems.org/
+  specs:
+    mini_portile2 (2.4.0)
+    nokogiri (1.10.3)
+      mini_portile2 (~> 2.4.0)
+
+PLATFORMS
+  ruby
+
+DEPENDENCIES
+  nokogiri
+
+BUNDLED WITH
+   2.1.4
diff --git a/pkgs/by-name/mp/mpdcron/fix-canonicalize-conflict-with-glibc.patch b/pkgs/by-name/mp/mpdcron/fix-canonicalize-conflict-with-glibc.patch
new file mode 100644
index 000000000000..dd89f8998498
--- /dev/null
+++ b/pkgs/by-name/mp/mpdcron/fix-canonicalize-conflict-with-glibc.patch
@@ -0,0 +1,22 @@
+diff --git a/ext/nokogiri/xml_document.c b/ext/nokogiri/xml_document.c
+index 1d2119c8..c1c87713 100644
+--- a/ext/nokogiri/xml_document.c
++++ b/ext/nokogiri/xml_document.c
+@@ -492,7 +492,7 @@ static int block_caller(void * ctx, xmlNodePtr _node, xmlNodePtr _parent)
+  * The block must return a non-nil, non-false value if the +obj+ passed in
+  * should be included in the canonicalized document.
+  */
+-static VALUE canonicalize(int argc, VALUE* argv, VALUE self)
++static VALUE nokogiri_xml_document_canonicalize(int argc, VALUE* argv, VALUE self)
+ {
+   VALUE mode;
+   VALUE incl_ns;
+@@ -573,7 +573,7 @@ void init_xml_document()
+   rb_define_method(klass, "encoding", encoding, 0);
+   rb_define_method(klass, "encoding=", set_encoding, 1);
+   rb_define_method(klass, "version", version, 0);
+-  rb_define_method(klass, "canonicalize", canonicalize, -1);
++  rb_define_method(klass, "nokogiri_xml_document_canonicalize", canonicalize, -1);
+   rb_define_method(klass, "dup", duplicate_document, -1);
+   rb_define_method(klass, "url", url, 0);
+   rb_define_method(klass, "create_entity", create_entity, -1);
diff --git a/pkgs/by-name/mp/mpdcron/gemset.nix b/pkgs/by-name/mp/mpdcron/gemset.nix
new file mode 100644
index 000000000000..ee254bb6354b
--- /dev/null
+++ b/pkgs/by-name/mp/mpdcron/gemset.nix
@@ -0,0 +1,36 @@
+{
+  mini_portile2 = {
+    groups = ["default"];
+    platforms = [];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "15zplpfw3knqifj9bpf604rb3wc1vhq6363pd6lvhayng8wql5vy";
+      type = "gem";
+    };
+    version = "2.4.0";
+  };
+  nokogiri = {
+    dependencies = ["mini_portile2"];
+    groups = ["default"];
+    platforms = [];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "02bjydih0j515szfv9mls195cvpyidh6ixm7dwbl3s2sbaxxk5s4";
+      type = "gem";
+    };
+
+    dontBuild = false;
+    patches = [
+      # Fixes a naming conflict of nokogiri's `canonicalize` function
+      # with one defined in glibc. This has been fixed upstream in 2020
+      # in a much newer version (1.15.5), but through the divergence
+      # of the affected file, the commit isn't directly applicable to
+      # the one packaged here:
+      #
+      # https://github.com/sparklemotion/nokogiri/pull/2106/commits/7a74cdbe4538e964023e5a0fdca58d8af708b91e
+      # https://github.com/sparklemotion/nokogiri/issues/2105
+      ./fix-canonicalize-conflict-with-glibc.patch
+    ];
+    version = "1.10.3";
+  };
+}
diff --git a/pkgs/by-name/mp/mpdcron/package.nix b/pkgs/by-name/mp/mpdcron/package.nix
new file mode 100644
index 000000000000..3ced3d5d1382
--- /dev/null
+++ b/pkgs/by-name/mp/mpdcron/package.nix
@@ -0,0 +1,62 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, autoconf
+, automake
+, libtool
+, pkg-config
+, glib
+, libdaemon
+, libmpdclient
+, curl
+, sqlite
+, bundlerEnv
+, libnotify
+, pandoc
+}:
+
+let
+  gemEnv = bundlerEnv {
+    name = "mpdcron-bundle";
+    gemdir = ./.;
+  };
+in stdenv.mkDerivation {
+  pname = "mpdcron";
+  version = "20161228";
+
+  src = fetchFromGitHub {
+    owner = "alip";
+    repo = "mpdcron";
+    rev = "e49e6049b8693d31887c538ddc7b19f5e8ca476b";
+    sha256 = "0vdksf6lcgmizqr5mqp0bbci259k0dj7gpmhx32md41jlmw5skaw";
+  };
+
+  nativeBuildInputs = [ autoconf automake pkg-config ];
+  buildInputs = [
+    libtool
+    glib
+    libdaemon
+    pandoc
+    libmpdclient
+    curl
+    sqlite
+    gemEnv.wrappedRuby
+    libnotify
+  ];
+
+  preConfigure = ''
+    ./autogen.sh
+  '';
+
+  configureFlags = [ "--enable-gmodule" "--with-standard-modules=all" ];
+
+  meta = with lib; {
+    description = "Cron like daemon for mpd";
+    homepage    = "http://alip.github.io/mpdcron/";
+    license     = licenses.gpl2Plus;
+    platforms   = platforms.unix;
+    maintainers = with maintainers; [ lovek323 manveru ];
+    broken      = stdenv.hostPlatform.isDarwin; # fails due to old nokogiri https://github.com/sparklemotion/nokogiri/discussions/3152#discussioncomment-8806607
+  };
+}
+# TODO: autoreconfHook this
diff --git a/pkgs/tools/audio/mpdcron/Gemfile b/pkgs/tools/audio/mpdcron/Gemfile
deleted file mode 100644
index e0814bc4ddab..000000000000
--- a/pkgs/tools/audio/mpdcron/Gemfile
+++ /dev/null
@@ -1,2 +0,0 @@
-source "https://rubygems.org"
-gem "nokogiri"
diff --git a/pkgs/tools/audio/mpdcron/Gemfile.lock b/pkgs/tools/audio/mpdcron/Gemfile.lock
deleted file mode 100644
index 603a9cfdafb1..000000000000
--- a/pkgs/tools/audio/mpdcron/Gemfile.lock
+++ /dev/null
@@ -1,15 +0,0 @@
-GEM
-  remote: https://rubygems.org/
-  specs:
-    mini_portile2 (2.4.0)
-    nokogiri (1.10.3)
-      mini_portile2 (~> 2.4.0)
-
-PLATFORMS
-  ruby
-
-DEPENDENCIES
-  nokogiri
-
-BUNDLED WITH
-   2.1.4
diff --git a/pkgs/tools/audio/mpdcron/default.nix b/pkgs/tools/audio/mpdcron/default.nix
deleted file mode 100644
index 3ced3d5d1382..000000000000
--- a/pkgs/tools/audio/mpdcron/default.nix
+++ /dev/null
@@ -1,62 +0,0 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, autoconf
-, automake
-, libtool
-, pkg-config
-, glib
-, libdaemon
-, libmpdclient
-, curl
-, sqlite
-, bundlerEnv
-, libnotify
-, pandoc
-}:
-
-let
-  gemEnv = bundlerEnv {
-    name = "mpdcron-bundle";
-    gemdir = ./.;
-  };
-in stdenv.mkDerivation {
-  pname = "mpdcron";
-  version = "20161228";
-
-  src = fetchFromGitHub {
-    owner = "alip";
-    repo = "mpdcron";
-    rev = "e49e6049b8693d31887c538ddc7b19f5e8ca476b";
-    sha256 = "0vdksf6lcgmizqr5mqp0bbci259k0dj7gpmhx32md41jlmw5skaw";
-  };
-
-  nativeBuildInputs = [ autoconf automake pkg-config ];
-  buildInputs = [
-    libtool
-    glib
-    libdaemon
-    pandoc
-    libmpdclient
-    curl
-    sqlite
-    gemEnv.wrappedRuby
-    libnotify
-  ];
-
-  preConfigure = ''
-    ./autogen.sh
-  '';
-
-  configureFlags = [ "--enable-gmodule" "--with-standard-modules=all" ];
-
-  meta = with lib; {
-    description = "Cron like daemon for mpd";
-    homepage    = "http://alip.github.io/mpdcron/";
-    license     = licenses.gpl2Plus;
-    platforms   = platforms.unix;
-    maintainers = with maintainers; [ lovek323 manveru ];
-    broken      = stdenv.hostPlatform.isDarwin; # fails due to old nokogiri https://github.com/sparklemotion/nokogiri/discussions/3152#discussioncomment-8806607
-  };
-}
-# TODO: autoreconfHook this
diff --git a/pkgs/tools/audio/mpdcron/fix-canonicalize-conflict-with-glibc.patch b/pkgs/tools/audio/mpdcron/fix-canonicalize-conflict-with-glibc.patch
deleted file mode 100644
index dd89f8998498..000000000000
--- a/pkgs/tools/audio/mpdcron/fix-canonicalize-conflict-with-glibc.patch
+++ /dev/null
@@ -1,22 +0,0 @@
-diff --git a/ext/nokogiri/xml_document.c b/ext/nokogiri/xml_document.c
-index 1d2119c8..c1c87713 100644
---- a/ext/nokogiri/xml_document.c
-+++ b/ext/nokogiri/xml_document.c
-@@ -492,7 +492,7 @@ static int block_caller(void * ctx, xmlNodePtr _node, xmlNodePtr _parent)
-  * The block must return a non-nil, non-false value if the +obj+ passed in
-  * should be included in the canonicalized document.
-  */
--static VALUE canonicalize(int argc, VALUE* argv, VALUE self)
-+static VALUE nokogiri_xml_document_canonicalize(int argc, VALUE* argv, VALUE self)
- {
-   VALUE mode;
-   VALUE incl_ns;
-@@ -573,7 +573,7 @@ void init_xml_document()
-   rb_define_method(klass, "encoding", encoding, 0);
-   rb_define_method(klass, "encoding=", set_encoding, 1);
-   rb_define_method(klass, "version", version, 0);
--  rb_define_method(klass, "canonicalize", canonicalize, -1);
-+  rb_define_method(klass, "nokogiri_xml_document_canonicalize", canonicalize, -1);
-   rb_define_method(klass, "dup", duplicate_document, -1);
-   rb_define_method(klass, "url", url, 0);
-   rb_define_method(klass, "create_entity", create_entity, -1);
diff --git a/pkgs/tools/audio/mpdcron/gemset.nix b/pkgs/tools/audio/mpdcron/gemset.nix
deleted file mode 100644
index ee254bb6354b..000000000000
--- a/pkgs/tools/audio/mpdcron/gemset.nix
+++ /dev/null
@@ -1,36 +0,0 @@
-{
-  mini_portile2 = {
-    groups = ["default"];
-    platforms = [];
-    source = {
-      remotes = ["https://rubygems.org"];
-      sha256 = "15zplpfw3knqifj9bpf604rb3wc1vhq6363pd6lvhayng8wql5vy";
-      type = "gem";
-    };
-    version = "2.4.0";
-  };
-  nokogiri = {
-    dependencies = ["mini_portile2"];
-    groups = ["default"];
-    platforms = [];
-    source = {
-      remotes = ["https://rubygems.org"];
-      sha256 = "02bjydih0j515szfv9mls195cvpyidh6ixm7dwbl3s2sbaxxk5s4";
-      type = "gem";
-    };
-
-    dontBuild = false;
-    patches = [
-      # Fixes a naming conflict of nokogiri's `canonicalize` function
-      # with one defined in glibc. This has been fixed upstream in 2020
-      # in a much newer version (1.15.5), but through the divergence
-      # of the affected file, the commit isn't directly applicable to
-      # the one packaged here:
-      #
-      # https://github.com/sparklemotion/nokogiri/pull/2106/commits/7a74cdbe4538e964023e5a0fdca58d8af708b91e
-      # https://github.com/sparklemotion/nokogiri/issues/2105
-      ./fix-canonicalize-conflict-with-glibc.patch
-    ];
-    version = "1.10.3";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9716192bb3f5..42d6011dfb91 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2605,8 +2605,6 @@ with pkgs;
     inherit (gst_all_1) gstreamer gst-plugins-base;
   };
 
-  mpdcron = callPackage ../tools/audio/mpdcron { };
-
   mpd-sima = python3Packages.callPackage ../tools/audio/mpd-sima { };
 
   nix-output-monitor = callPackage ../tools/nix/nix-output-monitor { };
