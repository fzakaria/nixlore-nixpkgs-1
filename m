From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] showoff: Migrate to by-name
Date: Mon, 05 May 2025 19:06:27 +0000
Message-ID: <404449.patch.7ddeeeaa7b92@nixpkgs.nixlore.dev>
In-Reply-To: <404449@nixpkgs.nixlore.dev>
References: <404449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404449/commits/7ddeeeaa7b92b262759d5abb5eff4f3faa9c2745
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sh/showoff/Gemfile        |   6 +
 pkgs/by-name/sh/showoff/Gemfile.lock   |  83 ++++++
 pkgs/by-name/sh/showoff/gemset.nix     | 380 +++++++++++++++++++++++++
 pkgs/by-name/sh/showoff/package.nix    |  25 ++
 pkgs/servers/http/showoff/Gemfile      |   6 -
 pkgs/servers/http/showoff/Gemfile.lock |  83 ------
 pkgs/servers/http/showoff/default.nix  |  25 --
 pkgs/servers/http/showoff/gemset.nix   | 380 -------------------------
 pkgs/top-level/all-packages.nix        |   2 -
 9 files changed, 494 insertions(+), 496 deletions(-)
 create mode 100644 pkgs/by-name/sh/showoff/Gemfile
 create mode 100644 pkgs/by-name/sh/showoff/Gemfile.lock
 create mode 100644 pkgs/by-name/sh/showoff/gemset.nix
 create mode 100644 pkgs/by-name/sh/showoff/package.nix
 delete mode 100644 pkgs/servers/http/showoff/Gemfile
 delete mode 100644 pkgs/servers/http/showoff/Gemfile.lock
 delete mode 100644 pkgs/servers/http/showoff/default.nix
 delete mode 100644 pkgs/servers/http/showoff/gemset.nix

diff --git a/pkgs/by-name/sh/showoff/Gemfile b/pkgs/by-name/sh/showoff/Gemfile
new file mode 100644
index 000000000000..f25b166e154d
--- /dev/null
+++ b/pkgs/by-name/sh/showoff/Gemfile
@@ -0,0 +1,6 @@
+source 'https://rubygems.org'
+gem 'showoff'
+
+gem "rexml", "~> 3.4"
+
+gem "pdfkit", "~> 0.8.7"
diff --git a/pkgs/by-name/sh/showoff/Gemfile.lock b/pkgs/by-name/sh/showoff/Gemfile.lock
new file mode 100644
index 000000000000..d38babcc650a
--- /dev/null
+++ b/pkgs/by-name/sh/showoff/Gemfile.lock
@@ -0,0 +1,83 @@
+GEM
+  remote: https://rubygems.org/
+  specs:
+    addressable (2.8.7)
+      public_suffix (>= 2.0.2, < 7.0)
+    commonmarker (0.23.11)
+    concurrent-ruby (1.3.5)
+    csv (3.3.2)
+    daemons (1.4.1)
+    em-websocket (0.3.8)
+      addressable (>= 2.1.1)
+      eventmachine (>= 0.12.9)
+    eventmachine (1.2.7)
+    fidget (0.0.6)
+      ruby-dbus (< 0.15.0)
+    gli (2.22.2)
+      ostruct
+    htmlentities (4.3.4)
+    i18n (1.14.7)
+      concurrent-ruby (~> 1.0)
+    iso-639 (0.3.8)
+      csv
+    json (2.10.2)
+    mini_portile2 (2.8.8)
+    mustermann (2.0.2)
+      ruby2_keywords (~> 0.0.1)
+    nokogiri (1.18.5)
+      mini_portile2 (~> 2.8.2)
+      racc (~> 1.4)
+    ostruct (0.6.1)
+    parslet (2.0.0)
+    pdfkit (0.8.7.3)
+    public_suffix (6.0.1)
+    racc (1.8.1)
+    rack (2.2.13)
+    rack-contrib (2.5.0)
+      rack (< 4)
+    rack-protection (2.2.4)
+      rack
+    redcarpet (3.6.1)
+    rexml (3.4.1)
+    ruby-dbus (0.14.1)
+    ruby2_keywords (0.0.5)
+    showoff (0.20.4)
+      commonmarker (~> 0.21)
+      fidget (~> 0.0)
+      gli (~> 2.20)
+      htmlentities (~> 4.3)
+      i18n (~> 1.8)
+      iso-639 (~> 0.3)
+      json (~> 2.5)
+      nokogiri (~> 1.11)
+      parslet (~> 2.0)
+      rack-contrib (~> 2.3)
+      redcarpet (~> 3.5)
+      sinatra (~> 2.1)
+      sinatra-websocket (~> 0.3)
+      tilt (~> 2.0)
+    sinatra (2.2.4)
+      mustermann (~> 2.0)
+      rack (~> 2.2)
+      rack-protection (= 2.2.4)
+      tilt (~> 2.0)
+    sinatra-websocket (0.3.1)
+      em-websocket (~> 0.3.6)
+      eventmachine
+      thin (>= 1.3.1, < 2.0.0)
+    thin (1.8.2)
+      daemons (~> 1.0, >= 1.0.9)
+      eventmachine (~> 1.0, >= 1.0.4)
+      rack (>= 1, < 3)
+    tilt (2.6.0)
+
+PLATFORMS
+  ruby
+
+DEPENDENCIES
+  pdfkit (~> 0.8.7)
+  rexml (~> 3.4)
+  showoff
+
+BUNDLED WITH
+   2.6.2
diff --git a/pkgs/by-name/sh/showoff/gemset.nix b/pkgs/by-name/sh/showoff/gemset.nix
new file mode 100644
index 000000000000..c3836a6716a1
--- /dev/null
+++ b/pkgs/by-name/sh/showoff/gemset.nix
@@ -0,0 +1,380 @@
+{
+  addressable = {
+    dependencies = [ "public_suffix" ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0cl2qpvwiffym62z991ynks7imsm87qmgxf0yfsmlwzkgi9qcaa6";
+      type = "gem";
+    };
+    version = "2.8.7";
+  };
+  commonmarker = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1gyjwd7in1nlf8zai2fxazxi8cy6xjzswdcjway520blb39ka7cx";
+      type = "gem";
+    };
+    version = "0.23.11";
+  };
+  concurrent-ruby = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1ipbrgvf0pp6zxdk5ascp6i29aybz2bx9wdrlchjmpx6mhvkwfw1";
+      type = "gem";
+    };
+    version = "1.3.5";
+  };
+  csv = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0kmx36jjh2sahd989vcvw74lrlv07dqc3rnxchc5sj2ywqsw3w3g";
+      type = "gem";
+    };
+    version = "3.3.2";
+  };
+  daemons = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "07cszb0zl8mqmwhc8a2yfg36vi6lbgrp4pa5bvmryrpcz9v6viwg";
+      type = "gem";
+    };
+    version = "1.4.1";
+  };
+  em-websocket = {
+    dependencies = [
+      "addressable"
+      "eventmachine"
+    ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0xkb1rc6dd3y5s7qsp4wqrri3n9gwsbvnwwv6xwgp241jxdpp4iq";
+      type = "gem";
+    };
+    version = "0.3.8";
+  };
+  eventmachine = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0wh9aqb0skz80fhfn66lbpr4f86ya2z5rx6gm5xlfhd05bj1ch4r";
+      type = "gem";
+    };
+    version = "1.2.7";
+  };
+  fidget = {
+    dependencies = [ "ruby-dbus" ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "04g2846wjlb8ms5041lv37aqs4jzsziwv58bxg7yzc61pdvi4ksb";
+      type = "gem";
+    };
+    version = "0.0.6";
+  };
+  gli = {
+    dependencies = [ "ostruct" ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1c2x5wh3d3mz8vg5bs7c5is0zvc56j6a2b4biv5z1w5hi1n8s3jq";
+      type = "gem";
+    };
+    version = "2.22.2";
+  };
+  htmlentities = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1nkklqsn8ir8wizzlakncfv42i32wc0w9hxp00hvdlgjr7376nhj";
+      type = "gem";
+    };
+    version = "4.3.4";
+  };
+  i18n = {
+    dependencies = [ "concurrent-ruby" ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "03sx3ahz1v5kbqjwxj48msw3maplpp2iyzs22l4jrzrqh4zmgfnf";
+      type = "gem";
+    };
+    version = "1.14.7";
+  };
+  iso-639 = {
+    dependencies = [ "csv" ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0dbmprc4j9qw6xjn7cs8s2sa1czfz1pf62bn6kd7ydjm9d511f28";
+      type = "gem";
+    };
+    version = "0.3.8";
+  };
+  json = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "01lbdaizhkxmrw4y8j3wpvsryvnvzmg0pfs56c52laq2jgdfmq1l";
+      type = "gem";
+    };
+    version = "2.10.2";
+  };
+  mini_portile2 = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0x8asxl83msn815lwmb2d7q5p29p7drhjv5va0byhk60v9n16iwf";
+      type = "gem";
+    };
+    version = "2.8.8";
+  };
+  mustermann = {
+    dependencies = [ "ruby2_keywords" ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0m70qz27mlv2rhk4j1li6pw797gmiwwqg02vcgxcxr1rq2v53rnb";
+      type = "gem";
+    };
+    version = "2.0.2";
+  };
+  nokogiri = {
+    dependencies = [
+      "mini_portile2"
+      "racc"
+    ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1p1nl5gqs56wlv2gwzdj0px3dw018ywpkg14a4s23b0qjkdgi9n8";
+      type = "gem";
+    };
+    version = "1.18.5";
+  };
+  ostruct = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "05xqijcf80sza5pnlp1c8whdaay8x5dc13214ngh790zrizgp8q9";
+      type = "gem";
+    };
+    version = "0.6.1";
+  };
+  parslet = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "01pnw6ymz6nynklqvqxs4bcai25kcvnd5x4id9z3vd1rbmlk0lfl";
+      type = "gem";
+    };
+    version = "2.0.0";
+  };
+  pdfkit = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1nmp0csvkh99x1ii6pq29j8424g40lfb7k9ajfkkpzgwygpfk6fd";
+      type = "gem";
+    };
+    version = "0.8.7.3";
+  };
+  public_suffix = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0vqcw3iwby3yc6avs1vb3gfd0vcp2v7q310665dvxfswmcf4xm31";
+      type = "gem";
+    };
+    version = "6.0.1";
+  };
+  racc = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0byn0c9nkahsl93y9ln5bysq4j31q8xkf2ws42swighxd4lnjzsa";
+      type = "gem";
+    };
+    version = "1.8.1";
+  };
+  rack = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1yzhcwvfkrlb8l79w24yjclv636jn6rnznp95shmssk934bi1vnc";
+      type = "gem";
+    };
+    version = "2.2.13";
+  };
+  rack-contrib = {
+    dependencies = [ "rack" ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "00idlf24sd64y5mcvs6w0f5snam7mv6w8c1i2zwp0cla5gl2rgai";
+      type = "gem";
+    };
+    version = "2.5.0";
+  };
+  rack-protection = {
+    dependencies = [ "rack" ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1d6irsigm0i4ig1m47c94kixi3wb8jnxwvwkl8qxvyngmb73srl2";
+      type = "gem";
+    };
+    version = "2.2.4";
+  };
+  redcarpet = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0iglapqs4av4za9yfaac0lna7s16fq2xn36wpk380m55d8792i6l";
+      type = "gem";
+    };
+    version = "3.6.1";
+  };
+  rexml = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1jmbf6lf7pcyacpb939xjjpn1f84c3nw83dy3p1lwjx0l2ljfif7";
+      type = "gem";
+    };
+    version = "3.4.1";
+  };
+  ruby-dbus = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "16lsqdwas6ngyyvq51l7lynj5ayis17zm5hpsg5x3m3n6r5k2gv4";
+      type = "gem";
+    };
+    version = "0.14.1";
+  };
+  ruby2_keywords = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1vz322p8n39hz3b4a9gkmz9y7a5jaz41zrm2ywf31dvkqm03glgz";
+      type = "gem";
+    };
+    version = "0.0.5";
+  };
+  showoff = {
+    dependencies = [
+      "commonmarker"
+      "fidget"
+      "gli"
+      "htmlentities"
+      "i18n"
+      "iso-639"
+      "json"
+      "nokogiri"
+      "parslet"
+      "rack-contrib"
+      "redcarpet"
+      "sinatra"
+      "sinatra-websocket"
+      "tilt"
+    ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "109v234fwjkawf8axm5mgn22jag3cql7p09hlkclpn77p35gwjqc";
+      type = "gem";
+    };
+    version = "0.20.4";
+  };
+  sinatra = {
+    dependencies = [
+      "mustermann"
+      "rack"
+      "rack-protection"
+      "tilt"
+    ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0wkc079h6hzq737j4wycpnv7c38mhd0rl33pszyy7768zzvyjc9y";
+      type = "gem";
+    };
+    version = "2.2.4";
+  };
+  sinatra-websocket = {
+    dependencies = [
+      "em-websocket"
+      "eventmachine"
+      "thin"
+    ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0as52mfw34z3ba6qjab009h2rdn0za0iwrc42kw948hbb8qzcm5m";
+      type = "gem";
+    };
+    version = "0.3.1";
+  };
+  thin = {
+    dependencies = [
+      "daemons"
+      "eventmachine"
+      "rack"
+    ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "08g1yq6zzvgndj8fd98ah7pp8g2diw28p8bfjgv7rvjvp8d2am8w";
+      type = "gem";
+    };
+    version = "1.8.2";
+  };
+  tilt = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0szpapi229v3scrvw1pgy0vpjm7z3qlf58m1198kxn70cs278g96";
+      type = "gem";
+    };
+    version = "2.6.0";
+  };
+}
diff --git a/pkgs/by-name/sh/showoff/package.nix b/pkgs/by-name/sh/showoff/package.nix
new file mode 100644
index 000000000000..9c94b43b77d6
--- /dev/null
+++ b/pkgs/by-name/sh/showoff/package.nix
@@ -0,0 +1,25 @@
+{
+  lib,
+  bundlerApp,
+  bundlerUpdateScript,
+}:
+
+bundlerApp {
+  pname = "showoff";
+  gemdir = ./.;
+  exes = [ "showoff" ];
+
+  passthru.updateScript = bundlerUpdateScript "showoff";
+
+  meta = with lib; {
+    description = "Slideshow presentation tool with a twist";
+    longDescription = "It runs as a web application, with audience interactivity features. This means that your audience can follow along in their own browsers, can download supplemental materials, can participate in quizzes or polls, post questions for the presenter, etc. By default, their slideshows will synchronize with the presenter, but they can switch to self-navigation mode";
+    homepage = "https://puppetlabs.github.io/showoff/";
+    license = with licenses; mit;
+    platforms = platforms.unix;
+    maintainers = with maintainers; [
+      maxwilson
+      nicknovitski
+    ];
+  };
+}
diff --git a/pkgs/servers/http/showoff/Gemfile b/pkgs/servers/http/showoff/Gemfile
deleted file mode 100644
index f25b166e154d..000000000000
--- a/pkgs/servers/http/showoff/Gemfile
+++ /dev/null
@@ -1,6 +0,0 @@
-source 'https://rubygems.org'
-gem 'showoff'
-
-gem "rexml", "~> 3.4"
-
-gem "pdfkit", "~> 0.8.7"
diff --git a/pkgs/servers/http/showoff/Gemfile.lock b/pkgs/servers/http/showoff/Gemfile.lock
deleted file mode 100644
index d38babcc650a..000000000000
--- a/pkgs/servers/http/showoff/Gemfile.lock
+++ /dev/null
@@ -1,83 +0,0 @@
-GEM
-  remote: https://rubygems.org/
-  specs:
-    addressable (2.8.7)
-      public_suffix (>= 2.0.2, < 7.0)
-    commonmarker (0.23.11)
-    concurrent-ruby (1.3.5)
-    csv (3.3.2)
-    daemons (1.4.1)
-    em-websocket (0.3.8)
-      addressable (>= 2.1.1)
-      eventmachine (>= 0.12.9)
-    eventmachine (1.2.7)
-    fidget (0.0.6)
-      ruby-dbus (< 0.15.0)
-    gli (2.22.2)
-      ostruct
-    htmlentities (4.3.4)
-    i18n (1.14.7)
-      concurrent-ruby (~> 1.0)
-    iso-639 (0.3.8)
-      csv
-    json (2.10.2)
-    mini_portile2 (2.8.8)
-    mustermann (2.0.2)
-      ruby2_keywords (~> 0.0.1)
-    nokogiri (1.18.5)
-      mini_portile2 (~> 2.8.2)
-      racc (~> 1.4)
-    ostruct (0.6.1)
-    parslet (2.0.0)
-    pdfkit (0.8.7.3)
-    public_suffix (6.0.1)
-    racc (1.8.1)
-    rack (2.2.13)
-    rack-contrib (2.5.0)
-      rack (< 4)
-    rack-protection (2.2.4)
-      rack
-    redcarpet (3.6.1)
-    rexml (3.4.1)
-    ruby-dbus (0.14.1)
-    ruby2_keywords (0.0.5)
-    showoff (0.20.4)
-      commonmarker (~> 0.21)
-      fidget (~> 0.0)
-      gli (~> 2.20)
-      htmlentities (~> 4.3)
-      i18n (~> 1.8)
-      iso-639 (~> 0.3)
-      json (~> 2.5)
-      nokogiri (~> 1.11)
-      parslet (~> 2.0)
-      rack-contrib (~> 2.3)
-      redcarpet (~> 3.5)
-      sinatra (~> 2.1)
-      sinatra-websocket (~> 0.3)
-      tilt (~> 2.0)
-    sinatra (2.2.4)
-      mustermann (~> 2.0)
-      rack (~> 2.2)
-      rack-protection (= 2.2.4)
-      tilt (~> 2.0)
-    sinatra-websocket (0.3.1)
-      em-websocket (~> 0.3.6)
-      eventmachine
-      thin (>= 1.3.1, < 2.0.0)
-    thin (1.8.2)
-      daemons (~> 1.0, >= 1.0.9)
-      eventmachine (~> 1.0, >= 1.0.4)
-      rack (>= 1, < 3)
-    tilt (2.6.0)
-
-PLATFORMS
-  ruby
-
-DEPENDENCIES
-  pdfkit (~> 0.8.7)
-  rexml (~> 3.4)
-  showoff
-
-BUNDLED WITH
-   2.6.2
diff --git a/pkgs/servers/http/showoff/default.nix b/pkgs/servers/http/showoff/default.nix
deleted file mode 100644
index 9c94b43b77d6..000000000000
--- a/pkgs/servers/http/showoff/default.nix
+++ /dev/null
@@ -1,25 +0,0 @@
-{
-  lib,
-  bundlerApp,
-  bundlerUpdateScript,
-}:
-
-bundlerApp {
-  pname = "showoff";
-  gemdir = ./.;
-  exes = [ "showoff" ];
-
-  passthru.updateScript = bundlerUpdateScript "showoff";
-
-  meta = with lib; {
-    description = "Slideshow presentation tool with a twist";
-    longDescription = "It runs as a web application, with audience interactivity features. This means that your audience can follow along in their own browsers, can download supplemental materials, can participate in quizzes or polls, post questions for the presenter, etc. By default, their slideshows will synchronize with the presenter, but they can switch to self-navigation mode";
-    homepage = "https://puppetlabs.github.io/showoff/";
-    license = with licenses; mit;
-    platforms = platforms.unix;
-    maintainers = with maintainers; [
-      maxwilson
-      nicknovitski
-    ];
-  };
-}
diff --git a/pkgs/servers/http/showoff/gemset.nix b/pkgs/servers/http/showoff/gemset.nix
deleted file mode 100644
index c3836a6716a1..000000000000
--- a/pkgs/servers/http/showoff/gemset.nix
+++ /dev/null
@@ -1,380 +0,0 @@
-{
-  addressable = {
-    dependencies = [ "public_suffix" ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0cl2qpvwiffym62z991ynks7imsm87qmgxf0yfsmlwzkgi9qcaa6";
-      type = "gem";
-    };
-    version = "2.8.7";
-  };
-  commonmarker = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "1gyjwd7in1nlf8zai2fxazxi8cy6xjzswdcjway520blb39ka7cx";
-      type = "gem";
-    };
-    version = "0.23.11";
-  };
-  concurrent-ruby = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "1ipbrgvf0pp6zxdk5ascp6i29aybz2bx9wdrlchjmpx6mhvkwfw1";
-      type = "gem";
-    };
-    version = "1.3.5";
-  };
-  csv = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0kmx36jjh2sahd989vcvw74lrlv07dqc3rnxchc5sj2ywqsw3w3g";
-      type = "gem";
-    };
-    version = "3.3.2";
-  };
-  daemons = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "07cszb0zl8mqmwhc8a2yfg36vi6lbgrp4pa5bvmryrpcz9v6viwg";
-      type = "gem";
-    };
-    version = "1.4.1";
-  };
-  em-websocket = {
-    dependencies = [
-      "addressable"
-      "eventmachine"
-    ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0xkb1rc6dd3y5s7qsp4wqrri3n9gwsbvnwwv6xwgp241jxdpp4iq";
-      type = "gem";
-    };
-    version = "0.3.8";
-  };
-  eventmachine = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0wh9aqb0skz80fhfn66lbpr4f86ya2z5rx6gm5xlfhd05bj1ch4r";
-      type = "gem";
-    };
-    version = "1.2.7";
-  };
-  fidget = {
-    dependencies = [ "ruby-dbus" ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "04g2846wjlb8ms5041lv37aqs4jzsziwv58bxg7yzc61pdvi4ksb";
-      type = "gem";
-    };
-    version = "0.0.6";
-  };
-  gli = {
-    dependencies = [ "ostruct" ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "1c2x5wh3d3mz8vg5bs7c5is0zvc56j6a2b4biv5z1w5hi1n8s3jq";
-      type = "gem";
-    };
-    version = "2.22.2";
-  };
-  htmlentities = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "1nkklqsn8ir8wizzlakncfv42i32wc0w9hxp00hvdlgjr7376nhj";
-      type = "gem";
-    };
-    version = "4.3.4";
-  };
-  i18n = {
-    dependencies = [ "concurrent-ruby" ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "03sx3ahz1v5kbqjwxj48msw3maplpp2iyzs22l4jrzrqh4zmgfnf";
-      type = "gem";
-    };
-    version = "1.14.7";
-  };
-  iso-639 = {
-    dependencies = [ "csv" ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0dbmprc4j9qw6xjn7cs8s2sa1czfz1pf62bn6kd7ydjm9d511f28";
-      type = "gem";
-    };
-    version = "0.3.8";
-  };
-  json = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "01lbdaizhkxmrw4y8j3wpvsryvnvzmg0pfs56c52laq2jgdfmq1l";
-      type = "gem";
-    };
-    version = "2.10.2";
-  };
-  mini_portile2 = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0x8asxl83msn815lwmb2d7q5p29p7drhjv5va0byhk60v9n16iwf";
-      type = "gem";
-    };
-    version = "2.8.8";
-  };
-  mustermann = {
-    dependencies = [ "ruby2_keywords" ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0m70qz27mlv2rhk4j1li6pw797gmiwwqg02vcgxcxr1rq2v53rnb";
-      type = "gem";
-    };
-    version = "2.0.2";
-  };
-  nokogiri = {
-    dependencies = [
-      "mini_portile2"
-      "racc"
-    ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "1p1nl5gqs56wlv2gwzdj0px3dw018ywpkg14a4s23b0qjkdgi9n8";
-      type = "gem";
-    };
-    version = "1.18.5";
-  };
-  ostruct = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "05xqijcf80sza5pnlp1c8whdaay8x5dc13214ngh790zrizgp8q9";
-      type = "gem";
-    };
-    version = "0.6.1";
-  };
-  parslet = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "01pnw6ymz6nynklqvqxs4bcai25kcvnd5x4id9z3vd1rbmlk0lfl";
-      type = "gem";
-    };
-    version = "2.0.0";
-  };
-  pdfkit = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "1nmp0csvkh99x1ii6pq29j8424g40lfb7k9ajfkkpzgwygpfk6fd";
-      type = "gem";
-    };
-    version = "0.8.7.3";
-  };
-  public_suffix = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0vqcw3iwby3yc6avs1vb3gfd0vcp2v7q310665dvxfswmcf4xm31";
-      type = "gem";
-    };
-    version = "6.0.1";
-  };
-  racc = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0byn0c9nkahsl93y9ln5bysq4j31q8xkf2ws42swighxd4lnjzsa";
-      type = "gem";
-    };
-    version = "1.8.1";
-  };
-  rack = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "1yzhcwvfkrlb8l79w24yjclv636jn6rnznp95shmssk934bi1vnc";
-      type = "gem";
-    };
-    version = "2.2.13";
-  };
-  rack-contrib = {
-    dependencies = [ "rack" ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "00idlf24sd64y5mcvs6w0f5snam7mv6w8c1i2zwp0cla5gl2rgai";
-      type = "gem";
-    };
-    version = "2.5.0";
-  };
-  rack-protection = {
-    dependencies = [ "rack" ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "1d6irsigm0i4ig1m47c94kixi3wb8jnxwvwkl8qxvyngmb73srl2";
-      type = "gem";
-    };
-    version = "2.2.4";
-  };
-  redcarpet = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0iglapqs4av4za9yfaac0lna7s16fq2xn36wpk380m55d8792i6l";
-      type = "gem";
-    };
-    version = "3.6.1";
-  };
-  rexml = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "1jmbf6lf7pcyacpb939xjjpn1f84c3nw83dy3p1lwjx0l2ljfif7";
-      type = "gem";
-    };
-    version = "3.4.1";
-  };
-  ruby-dbus = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "16lsqdwas6ngyyvq51l7lynj5ayis17zm5hpsg5x3m3n6r5k2gv4";
-      type = "gem";
-    };
-    version = "0.14.1";
-  };
-  ruby2_keywords = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "1vz322p8n39hz3b4a9gkmz9y7a5jaz41zrm2ywf31dvkqm03glgz";
-      type = "gem";
-    };
-    version = "0.0.5";
-  };
-  showoff = {
-    dependencies = [
-      "commonmarker"
-      "fidget"
-      "gli"
-      "htmlentities"
-      "i18n"
-      "iso-639"
-      "json"
-      "nokogiri"
-      "parslet"
-      "rack-contrib"
-      "redcarpet"
-      "sinatra"
-      "sinatra-websocket"
-      "tilt"
-    ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "109v234fwjkawf8axm5mgn22jag3cql7p09hlkclpn77p35gwjqc";
-      type = "gem";
-    };
-    version = "0.20.4";
-  };
-  sinatra = {
-    dependencies = [
-      "mustermann"
-      "rack"
-      "rack-protection"
-      "tilt"
-    ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0wkc079h6hzq737j4wycpnv7c38mhd0rl33pszyy7768zzvyjc9y";
-      type = "gem";
-    };
-    version = "2.2.4";
-  };
-  sinatra-websocket = {
-    dependencies = [
-      "em-websocket"
-      "eventmachine"
-      "thin"
-    ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0as52mfw34z3ba6qjab009h2rdn0za0iwrc42kw948hbb8qzcm5m";
-      type = "gem";
-    };
-    version = "0.3.1";
-  };
-  thin = {
-    dependencies = [
-      "daemons"
-      "eventmachine"
-      "rack"
-    ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "08g1yq6zzvgndj8fd98ah7pp8g2diw28p8bfjgv7rvjvp8d2am8w";
-      type = "gem";
-    };
-    version = "1.8.2";
-  };
-  tilt = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0szpapi229v3scrvw1pgy0vpjm7z3qlf58m1198kxn70cs278g96";
-      type = "gem";
-    };
-    version = "2.6.0";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9980abb870f3..afc353d8beb5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10945,8 +10945,6 @@ with pkgs;
     enableAirplay2 = true;
   };
 
-  showoff = callPackage ../servers/http/showoff { };
-
   stalwart-mail-webadmin = stalwart-mail.webadmin;
 
   ruby-zoom = callPackage ../tools/text/ruby-zoom { };
