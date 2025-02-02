From: "h0nIg" <h0nIg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cf-uaac: init at 4.27.0
Date: Sun, 02 Feb 2025 15:32:39 +0000
Message-ID: <378853.patch.5d8a56e2c1a5@nixpkgs.nixlore.dev>
In-Reply-To: <378853@nixpkgs.nixlore.dev>
References: <378853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378853/commits/5d8a56e2c1a52d15e6d2bbfb01d18c478d6ba4db
X-GitHub-Login: h0nIg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cf/cf-uaac/Gemfile      |   3 +
 pkgs/by-name/cf/cf-uaac/Gemfile.lock |  66 ++++++++
 pkgs/by-name/cf/cf-uaac/gemset.nix   | 238 +++++++++++++++++++++++++++
 pkgs/by-name/cf/cf-uaac/package.nix  |  24 +++
 4 files changed, 331 insertions(+)
 create mode 100644 pkgs/by-name/cf/cf-uaac/Gemfile
 create mode 100644 pkgs/by-name/cf/cf-uaac/Gemfile.lock
 create mode 100644 pkgs/by-name/cf/cf-uaac/gemset.nix
 create mode 100644 pkgs/by-name/cf/cf-uaac/package.nix

diff --git a/pkgs/by-name/cf/cf-uaac/Gemfile b/pkgs/by-name/cf/cf-uaac/Gemfile
new file mode 100644
index 000000000000..1f6da331af8d
--- /dev/null
+++ b/pkgs/by-name/cf/cf-uaac/Gemfile
@@ -0,0 +1,3 @@
+source 'https://rubygems.org'
+
+gem 'cf-uaac'
diff --git a/pkgs/by-name/cf/cf-uaac/Gemfile.lock b/pkgs/by-name/cf/cf-uaac/Gemfile.lock
new file mode 100644
index 000000000000..f118269c0819
--- /dev/null
+++ b/pkgs/by-name/cf/cf-uaac/Gemfile.lock
@@ -0,0 +1,66 @@
+GEM
+  remote: https://rubygems.org/
+  specs:
+    addressable (2.8.7)
+      public_suffix (>= 2.0.2, < 7.0)
+    base64 (0.2.0)
+    cf-uaa-lib (4.0.8)
+      addressable (~> 2.8, >= 2.8.0)
+      base64
+      httpclient (~> 2.8, >= 2.8.2.4)
+      json (~> 2.7)
+      mutex_m
+    cf-uaac (4.27.0)
+      cf-uaa-lib (~> 4.0.7)
+      em-http-request (~> 1.1, >= 1.1.2)
+      eventmachine (~> 1.2)
+      highline (>= 2, < 4)
+      json (~> 2.7)
+      launchy (>= 2.5, < 4.0)
+      rack (~> 3.0)
+    childprocess (5.1.0)
+      logger (~> 1.5)
+    cookiejar (0.3.4)
+    em-http-request (1.1.7)
+      addressable (>= 2.3.4)
+      cookiejar (!= 0.3.1)
+      em-socksify (>= 0.3)
+      eventmachine (>= 1.0.3)
+      http_parser.rb (>= 0.6.0)
+    em-socksify (0.3.3)
+      base64
+      eventmachine (>= 1.0.0.beta.4)
+    eventmachine (1.2.7)
+    eventmachine (1.2.7-x86-mingw32)
+    highline (3.1.2)
+      reline
+    http_parser.rb (0.8.0)
+    httpclient (2.8.3)
+    io-console (0.8.0)
+    json (2.9.1)
+    launchy (3.1.0)
+      addressable (~> 2.8)
+      childprocess (~> 5.0)
+      logger (~> 1.6)
+    logger (1.6.5)
+    mutex_m (0.3.0)
+    public_suffix (6.0.1)
+    rack (3.1.8)
+    reline (0.6.0)
+      io-console (~> 0.5)
+
+PLATFORMS
+  arm64-darwin-21
+  arm64-darwin-22
+  arm64-linux
+  ruby
+  x86-mingw32
+  x86_64-darwin-21
+  x86_64-darwin-22
+  x86_64-linux
+
+DEPENDENCIES
+  cf-uaac
+
+BUNDLED WITH
+   2.5.22
diff --git a/pkgs/by-name/cf/cf-uaac/gemset.nix b/pkgs/by-name/cf/cf-uaac/gemset.nix
new file mode 100644
index 000000000000..f062529029d0
--- /dev/null
+++ b/pkgs/by-name/cf/cf-uaac/gemset.nix
@@ -0,0 +1,238 @@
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
+  base64 = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "01qml0yilb9basf7is2614skjp8384h2pycfx86cr8023arfj98g";
+      type = "gem";
+    };
+    version = "0.2.0";
+  };
+  cf-uaa-lib = {
+    dependencies = [
+      "addressable"
+      "base64"
+      "httpclient"
+      "json"
+      "mutex_m"
+    ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0iisyq8bdsqsl97mc4yirp2vyylrcmfp20nq8afx6485cg25ygph";
+      type = "gem";
+    };
+    version = "4.0.8";
+  };
+  cf-uaac = {
+    dependencies = [
+      "cf-uaa-lib"
+      "em-http-request"
+      "eventmachine"
+      "highline"
+      "json"
+      "launchy"
+      "rack"
+    ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0a2mcxmlg34inrvi3f0k95jmi7gjf3iyvjfnisn1yycd7zlvn77k";
+      type = "gem";
+    };
+    version = "4.27.0";
+  };
+  childprocess = {
+    dependencies = [ "logger" ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1v5nalaarxnfdm6rxb7q6fmc6nx097jd630ax6h9ch7xw95li3cs";
+      type = "gem";
+    };
+    version = "5.1.0";
+  };
+  cookiejar = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1px0zlnlkwwp9prdkm2lamgy412y009646n2cgsa1xxsqk7nmc8i";
+      type = "gem";
+    };
+    version = "0.3.4";
+  };
+  em-http-request = {
+    dependencies = [
+      "addressable"
+      "cookiejar"
+      "em-socksify"
+      "eventmachine"
+      "http_parser.rb"
+    ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1azx5rgm1zvx7391sfwcxzyccs46x495vb34ql2ch83f58mwgyqn";
+      type = "gem";
+    };
+    version = "1.1.7";
+  };
+  em-socksify = {
+    dependencies = [
+      "base64"
+      "eventmachine"
+    ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1vbl74x9m4hccmmhcnp36s50mn7d81annfj3fcqjdhdcm2khi3bx";
+      type = "gem";
+    };
+    version = "0.3.3";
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
+  highline = {
+    dependencies = [ "reline" ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0jmvyhjp2v3iq47la7w6psrxbprnbnmzz0hxxski3vzn356x7jv7";
+      type = "gem";
+    };
+    version = "3.1.2";
+  };
+  "http_parser.rb" = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1gj4fmls0mf52dlr928gaq0c0cb0m3aqa9kaa6l0ikl2zbqk42as";
+      type = "gem";
+    };
+    version = "0.8.0";
+  };
+  httpclient = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "19mxmvghp7ki3klsxwrlwr431li7hm1lczhhj8z4qihl2acy8l99";
+      type = "gem";
+    };
+    version = "2.8.3";
+  };
+  io-console = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "18pgvl7lfjpichdfh1g50rpz0zpaqrpr52ybn9liv1v9pjn9ysnd";
+      type = "gem";
+    };
+    version = "0.8.0";
+  };
+  json = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "048danb0x10mpch6mf88mky35zjn6wk4hpbqq68ssbq58i3fzgfj";
+      type = "gem";
+    };
+    version = "2.9.1";
+  };
+  launchy = {
+    dependencies = [
+      "addressable"
+      "childprocess"
+      "logger"
+    ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0wlmlladcc1lar0n6qhcrc48j6hmn6ylyn75gajza0nqbivswr29";
+      type = "gem";
+    };
+    version = "3.1.0";
+  };
+  logger = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0sz584vw17pwrrc5zg6yd8lqcgfpjf4qplq3s7fr0r3505nybky3";
+      type = "gem";
+    };
+    version = "1.6.5";
+  };
+  mutex_m = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0l875dw0lk7b2ywa54l0wjcggs94vb7gs8khfw9li75n2sn09jyg";
+      type = "gem";
+    };
+    version = "0.3.0";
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
+  rack = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1cd13019gnnh2c0a3kj27ij5ibk72v0bmpypqv4l6ayw8g5cpyyk";
+      type = "gem";
+    };
+    version = "3.1.8";
+  };
+  reline = {
+    dependencies = [ "io-console" ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1lirwlw59apc8m1wjk85y2xidiv0fkxjn6f7p84yqmmyvish6qjp";
+      type = "gem";
+    };
+    version = "0.6.0";
+  };
+}
diff --git a/pkgs/by-name/cf/cf-uaac/package.nix b/pkgs/by-name/cf/cf-uaac/package.nix
new file mode 100644
index 000000000000..9f3a1007f13b
--- /dev/null
+++ b/pkgs/by-name/cf/cf-uaac/package.nix
@@ -0,0 +1,24 @@
+{
+  lib,
+  bundlerApp,
+  bundlerUpdateScript,
+  ruby,
+}:
+
+bundlerApp {
+  pname = "cf-uaac";
+  exes = [ "uaac" ];
+
+  inherit ruby;
+  gemdir = ./.;
+
+  passthru.updateScript = bundlerUpdateScript "cf-uaac";
+
+  meta = with lib; {
+    description = "CloudFoundry UAA Command Line Client";
+    homepage = "https://github.com/cloudfoundry/cf-uaac";
+    license = licenses.asl20;
+    platforms = platforms.unix;
+    mainProgram = "uaac";
+  };
+}
