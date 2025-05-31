From: "April Schleck" <april@exclusivelyducks.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] anystyle-cli: 1.3.1 -> 1.5.0
Date: Sat, 31 May 2025 03:51:21 +0000
Message-ID: <412562.patch.46e19a5d31a8@nixpkgs.nixlore.dev>
In-Reply-To: <412562@nixpkgs.nixlore.dev>
References: <412562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412562/commits/46e19a5d31a89a35279700d7ecac4d2d34eaded4
X-GitHub-Login: aschleck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also unbreaks the package
---
 pkgs/tools/misc/anystyle-cli/Gemfile          |   31 +-
 pkgs/tools/misc/anystyle-cli/Gemfile.lock     |  127 +-
 .../misc/anystyle-cli/anystyle-cli.gemspec    |   32 +
 pkgs/tools/misc/anystyle-cli/anystyle.gemspec |   52 -
 pkgs/tools/misc/anystyle-cli/default.nix      |   10 +-
 pkgs/tools/misc/anystyle-cli/gemset.nix       | 2018 +----------------
 6 files changed, 203 insertions(+), 2067 deletions(-)
 create mode 100644 pkgs/tools/misc/anystyle-cli/anystyle-cli.gemspec
 delete mode 100644 pkgs/tools/misc/anystyle-cli/anystyle.gemspec

diff --git a/pkgs/tools/misc/anystyle-cli/Gemfile b/pkgs/tools/misc/anystyle-cli/Gemfile
index be47216200d2..8d6364f03b20 100644
--- a/pkgs/tools/misc/anystyle-cli/Gemfile
+++ b/pkgs/tools/misc/anystyle-cli/Gemfile
@@ -1,37 +1,10 @@
 source 'https://rubygems.org'
 gemspec
 
-
 group :development, :test do
-  #gem 'anystyle-data', github: 'inukshuk/anystyle-data'
-  #gem 'wapiti', github: 'inukshuk/wapiti-ruby'
-  gem 'bibtex-ruby'
-  gem 'rake'
-  gem 'rspec', '~>3.0'
-  gem 'language_detector', github: 'feedbackmine/language_detector'
-  gem 'unicode-scripts'
-  gem 'edtf'
-  gem 'citeproc'
-  gem 'unicode_utils' if RUBY_VERSION < '2.4'
-end
-
-group :coverage do
-  gem 'simplecov', require: false
-  gem 'coveralls', require: false if ENV['CI']
+  gem 'anystyle', github: 'inukshuk/anystyle'
 end
 
 group :debug do
-  gem 'byebug', require: false
-end
-
-group :profile do
-  gem 'ruby-prof', require: false
-  gem 'gnuplot', require: false
-end
-
-group :extra do
-  gem 'lmdb'
-  gem 'redis'
-  gem 'redis-namespace'
-  gem 'yard'
+  gem 'debug', require: false
 end
diff --git a/pkgs/tools/misc/anystyle-cli/Gemfile.lock b/pkgs/tools/misc/anystyle-cli/Gemfile.lock
index 8d28ef808948..f32ab35dd7c4 100644
--- a/pkgs/tools/misc/anystyle-cli/Gemfile.lock
+++ b/pkgs/tools/misc/anystyle-cli/Gemfile.lock
@@ -1,99 +1,70 @@
 GIT
-  remote: https://github.com/feedbackmine/language_detector.git
-  revision: 89102790194150b3a8110ce691f9989b8ce70f8d
+  remote: https://github.com/inukshuk/anystyle.git
+  revision: c6f5fb2fa6e8ce9456ad1e1e88d6bba5f3d7731d
   specs:
-    language_detector (0.1.2)
+    anystyle (1.6.0)
+      anystyle-data (~> 1.3)
+      bibtex-ruby (~> 6.0)
+      namae (~> 1.0)
+      wapiti (~> 2.1)
 
 PATH
   remote: .
   specs:
-    anystyle (1.3.10)
-      anystyle-data (~> 1.2)
-      bibtex-ruby (~> 5.0)
+    anystyle-cli (1.5.0)
+      anystyle (~> 1.6)
       gli (~> 2.17)
-      namae (~> 1.0)
-      wapiti (~> 1.0, >= 1.0.2)
 
 GEM
   remote: https://rubygems.org/
   specs:
-    activesupport (6.0.3.2)
-      concurrent-ruby (~> 1.0, >= 1.0.2)
-      i18n (>= 0.7, < 2)
-      minitest (~> 5.1)
-      tzinfo (~> 1.1)
-      zeitwerk (~> 2.2, >= 2.2.2)
-    anystyle-data (1.2.0)
-    bibtex-ruby (5.1.4)
+    anystyle-data (1.3.0)
+    bibtex-ruby (6.1.0)
       latex-decode (~> 0.0)
-    builder (3.2.4)
-    byebug (11.1.3)
-    citeproc (1.0.10)
-      namae (~> 1.0)
-    concurrent-ruby (1.1.7)
-    diff-lcs (1.4.4)
-    docile (1.3.2)
-    edtf (3.0.5)
-      activesupport (>= 3.0, < 7.0)
-    gli (2.19.2)
-    gnuplot (2.6.2)
-    i18n (1.8.5)
-      concurrent-ruby (~> 1.0)
-    latex-decode (0.3.1)
-    lmdb (0.5.3)
-    minitest (5.14.1)
-    namae (1.0.1)
-    rake (13.0.1)
-    redis (4.2.1)
-    redis-namespace (1.8.0)
-      redis (>= 3.0.4)
-    rspec (3.9.0)
-      rspec-core (~> 3.9.0)
-      rspec-expectations (~> 3.9.0)
-      rspec-mocks (~> 3.9.0)
-    rspec-core (3.9.2)
-      rspec-support (~> 3.9.3)
-    rspec-expectations (3.9.2)
-      diff-lcs (>= 1.2.0, < 2.0)
-      rspec-support (~> 3.9.0)
-    rspec-mocks (3.9.1)
-      diff-lcs (>= 1.2.0, < 2.0)
-      rspec-support (~> 3.9.0)
-    rspec-support (3.9.3)
-    ruby-prof (1.4.1)
-    simplecov (0.19.0)
-      docile (~> 1.1)
-      simplecov-html (~> 0.11)
-    simplecov-html (0.12.2)
-    thread_safe (0.3.6)
-    tzinfo (1.2.7)
-      thread_safe (~> 0.1)
-    unicode-scripts (1.6.0)
-    wapiti (1.0.7)
+      racc (~> 1.7)
+    builder (3.3.0)
+    date (3.4.1)
+    debug (1.10.0)
+      irb (~> 1.10)
+      reline (>= 0.3.8)
+    erb (5.0.1)
+    gli (2.22.2)
+      ostruct
+    io-console (0.8.0)
+    irb (1.15.2)
+      pp (>= 0.6.0)
+      rdoc (>= 4.0.0)
+      reline (>= 0.4.2)
+    latex-decode (0.4.0)
+    namae (1.2.0)
+      racc (~> 1.7)
+    ostruct (0.6.1)
+    pp (0.6.2)
+      prettyprint
+    prettyprint (0.2.0)
+    psych (5.2.6)
+      date
+      stringio
+    racc (1.8.1)
+    rdoc (6.14.0)
+      erb
+      psych (>= 4.0.0)
+    reline (0.6.1)
+      io-console (~> 0.5)
+    rexml (3.4.1)
+    stringio (3.1.7)
+    wapiti (2.1.0)
       builder (~> 3.2)
-    yard (0.9.25)
-    zeitwerk (2.4.0)
+      rexml (~> 3.0)
 
 PLATFORMS
+  arm64-darwin-24
   ruby
 
 DEPENDENCIES
   anystyle!
-  bibtex-ruby
-  byebug
-  citeproc
-  edtf
-  gnuplot
-  language_detector!
-  lmdb
-  rake
-  redis
-  redis-namespace
-  rspec (~> 3.0)
-  ruby-prof
-  simplecov
-  unicode-scripts
-  yard
+  anystyle-cli!
+  debug
 
 BUNDLED WITH
-   2.1.4
+   2.5.22
diff --git a/pkgs/tools/misc/anystyle-cli/anystyle-cli.gemspec b/pkgs/tools/misc/anystyle-cli/anystyle-cli.gemspec
new file mode 100644
index 000000000000..51c9f782a75a
--- /dev/null
+++ b/pkgs/tools/misc/anystyle-cli/anystyle-cli.gemspec
@@ -0,0 +1,32 @@
+# -*- encoding: utf-8 -*-
+lib = File.expand_path('../lib/', __FILE__)
+$:.unshift lib unless $:.include?(lib)
+
+require 'anystyle/cli/version'
+
+Gem::Specification.new do |s|
+  s.name         = 'anystyle-cli'
+  s.version      = AnyStyle::CLI::VERSION.dup
+  s.platform     = Gem::Platform::RUBY
+  s.authors      = ['Sylvester Keil']
+  s.email        = ['http://sylvester.keil.or.at']
+  s.homepage     = 'http://anystyle.io'
+  s.summary      = 'AnyStyle CLI'
+  s.description  = 'A command line interface to the AnyStyle Parser and Finder.'
+  s.license      = 'BSD-2-Clause'
+  s.require_path = 'lib'
+  s.bindir       = 'bin'
+  s.executables  = ['anystyle']
+  s.required_ruby_version = '>= 2.3'
+
+  s.add_runtime_dependency('anystyle', '~>1.6')
+  s.add_runtime_dependency('gli', '~>2.17')
+
+  s.files = `git ls-files`.split("\n") - %w{
+    .gitignore
+    Gemfile
+    anystyle-cli.gemspec
+  }
+end
+
+# vim: syntax=ruby
diff --git a/pkgs/tools/misc/anystyle-cli/anystyle.gemspec b/pkgs/tools/misc/anystyle-cli/anystyle.gemspec
deleted file mode 100644
index 57db427fb024..000000000000
--- a/pkgs/tools/misc/anystyle-cli/anystyle.gemspec
+++ /dev/null
@@ -1,52 +0,0 @@
-# -*- encoding: utf-8 -*-
-lib = File.expand_path('../lib/', __FILE__)
-$:.unshift lib unless $:.include?(lib)
-
-require 'anystyle/version'
-
-Gem::Specification.new do |s|
-  s.name         = 'anystyle'
-  s.version      = AnyStyle::VERSION.dup
-  s.platform     = Gem::Platform::RUBY
-  s.authors      = ['Sylvester Keil']
-  s.email        = ['http://sylvester.keil.or.at']
-  s.homepage     = 'http://anystyle.io'
-  s.summary      = 'Smart and fast bibliography parser.'
-  s.description  = 'A sophisticated parser for academic reference lists and bibliographies based on machine learning algorithms using conditional random fields.'
-  s.license      = 'BSD-2-Clause'
-  s.executables  = []
-  s.require_path = 'lib'
-
-  s.required_ruby_version = '>= 2.2'
-
-  s.add_runtime_dependency('bibtex-ruby', '~>5.0')
-  s.add_runtime_dependency('anystyle-data', '~>1.2')
-  s.add_runtime_dependency('gli', '~>2.17')
-  s.add_runtime_dependency('wapiti', '~>1.0', '>=1.0.2')
-  s.add_runtime_dependency('namae', '~>1.0')
-
-  s.files =
-    `git ls-files`.split("\n") - `git ls-files spec`.split("\n") - %w{
-      .coveralls.yml
-      .gitignore
-      .rspec
-      .simplecov
-      .travis.yml
-      Gemfile
-      Rakefile
-      appveyor.yml
-      anystyle.gemspec
-      res/core.xml
-    }
-
-  s.rdoc_options = %w{
-    --line-numbers
-    --inline-source
-    --title "AnyStyle"
-    --main README.md
-  }
-  s.extra_rdoc_files = %w{README.md LICENSE}
-
-end
-
-# vim: syntax=ruby
diff --git a/pkgs/tools/misc/anystyle-cli/default.nix b/pkgs/tools/misc/anystyle-cli/default.nix
index 11fbcbcb1024..f5ae642eaeed 100644
--- a/pkgs/tools/misc/anystyle-cli/default.nix
+++ b/pkgs/tools/misc/anystyle-cli/default.nix
@@ -9,13 +9,13 @@ let
   deps = bundlerEnv rec {
     name = "anystyle-cli-${version}";
     source.sha256 = lib.fakeSha256;
-    version = "1.3.1";
+    version = "1.5.0";
     inherit ruby;
     gemdir = ./.;
     gemset = lib.recursiveUpdate (import ./gemset.nix) {
       anystyle.source = {
         remotes = [ "https://rubygems.org" ];
-        sha256 = "1w79zcia60nnnyrmyvpd10pmxrpk5c7lj9gmmblhwi8x5mfq9k0n";
+        sha256 = "C/OrU7guHzHdY80upEXRfhWmUYDxpI54NIvIjKv0znw=";
         type = "gem";
       };
     };
@@ -25,8 +25,8 @@ buildRubyGem rec {
   inherit ruby;
   gemName = "anystyle-cli";
   pname = gemName;
-  version = "1.3.1";
-  source.sha256 = "1a3ifwxwqkp5dnfk9r8qq8kgfb8k1pl7jjdghbb8ixbxz9ac7awy";
+  version = "1.5.0";
+  source.sha256 = "Bkk00PBk/6noCXgAbr1XUcdBq5vpdeL0ES02eeNA594=";
 
   propagatedBuildInputs = [ deps ];
 
@@ -41,7 +41,5 @@ buildRubyGem rec {
     maintainers = with maintainers; [ shamilton ];
     mainProgram = "anystyle";
     platforms = platforms.unix;
-    # error: passing argument 2 of 'rb_hash_foreach' from incompatible pointer type [-Wincompatible-pointer-types]
-    broken = true;
   };
 }
diff --git a/pkgs/tools/misc/anystyle-cli/gemset.nix b/pkgs/tools/misc/anystyle-cli/gemset.nix
index 9d3377022144..6532e1277684 100644
--- a/pkgs/tools/misc/anystyle-cli/gemset.nix
+++ b/pkgs/tools/misc/anystyle-cli/gemset.nix
@@ -1,2102 +1,316 @@
 {
-  activesupport = {
+  anystyle = {
     dependencies = [
-      "concurrent-ruby"
-      "i18n"
-      "minitest"
-      "tzinfo"
-      "zeitwerk"
+      "anystyle-data"
+      "bibtex-ruby"
+      "namae"
+      "wapiti"
     ];
     groups = [
-      "default"
       "development"
       "test"
     ];
     platforms = [ ];
     source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "02sh4q8izyfdnh7z2nj5mn5sklfvqgx9rrag5j3l51y8aqkrg2yk";
-      type = "gem";
+      fetchSubmodules = false;
+      rev = "c6f5fb2fa6e8ce9456ad1e1e88d6bba5f3d7731d";
+      sha256 = "1fshijsay20dqcvjwrdifv6z1w4xyc3j2rn3648cvq57gjrmxwl2";
+      type = "git";
+      url = "https://github.com/inukshuk/anystyle.git";
     };
-    version = "6.0.3.2";
+    version = "1.6.0";
   };
-  anystyle = {
+  anystyle-cli = {
     dependencies = [
-      "anystyle-data"
-      "bibtex-ruby"
+      "anystyle"
       "gli"
-      "namae"
-      "wapiti"
     ];
     groups = [ "default" ];
-    platforms = [
-      {
-        engine = "maglev";
-      }
-      {
-        engine = "maglev";
-      }
-      {
-        engine = "maglev";
-        version = "1.8";
-      }
-      {
-        engine = "maglev";
-        version = "1.8";
-      }
-      {
-        engine = "maglev";
-        version = "1.9";
-      }
-      {
-        engine = "maglev";
-        version = "1.9";
-      }
-      {
-        engine = "maglev";
-        version = "2.0";
-      }
-      {
-        engine = "maglev";
-        version = "2.0";
-      }
-      {
-        engine = "maglev";
-        version = "2.1";
-      }
-      {
-        engine = "maglev";
-        version = "2.1";
-      }
-      {
-        engine = "maglev";
-        version = "2.2";
-      }
-      {
-        engine = "maglev";
-        version = "2.2";
-      }
-      {
-        engine = "maglev";
-        version = "2.3";
-      }
-      {
-        engine = "maglev";
-        version = "2.3";
-      }
-      {
-        engine = "maglev";
-        version = "2.4";
-      }
-      {
-        engine = "maglev";
-        version = "2.4";
-      }
-      {
-        engine = "maglev";
-        version = "2.5";
-      }
-      {
-        engine = "maglev";
-        version = "2.5";
-      }
-      {
-        engine = "maglev";
-        version = "2.6";
-      }
-      {
-        engine = "maglev";
-        version = "2.6";
-      }
-      {
-        engine = "rbx";
-      }
-      {
-        engine = "rbx";
-      }
-      {
-        engine = "rbx";
-        version = "1.8";
-      }
-      {
-        engine = "rbx";
-        version = "1.9";
-      }
-      {
-        engine = "rbx";
-        version = "2.0";
-      }
-      {
-        engine = "rbx";
-        version = "2.1";
-      }
-      {
-        engine = "rbx";
-        version = "2.2";
-      }
-      {
-        engine = "rbx";
-        version = "2.3";
-      }
-      {
-        engine = "rbx";
-        version = "2.4";
-      }
-      {
-        engine = "rbx";
-        version = "2.5";
-      }
-      {
-        engine = "rbx";
-        version = "2.6";
-      }
-      {
-        engine = "ruby";
-      }
-      {
-        engine = "ruby";
-      }
-      {
-        engine = "ruby";
-      }
-      {
-        engine = "ruby";
-        version = "1.8";
-      }
-      {
-        engine = "ruby";
-        version = "1.8";
-      }
-      {
-        engine = "ruby";
-        version = "1.9";
-      }
-      {
-        engine = "ruby";
-        version = "1.9";
-      }
-      {
-        engine = "ruby";
-        version = "2.0";
-      }
-      {
-        engine = "ruby";
-        version = "2.0";
-      }
-      {
-        engine = "ruby";
-        version = "2.1";
-      }
-      {
-        engine = "ruby";
-        version = "2.1";
-      }
-      {
-        engine = "ruby";
-        version = "2.2";
-      }
-      {
-        engine = "ruby";
-        version = "2.2";
-      }
-      {
-        engine = "ruby";
-        version = "2.3";
-      }
-      {
-        engine = "ruby";
-        version = "2.3";
-      }
-      {
-        engine = "ruby";
-        version = "2.4";
-      }
-      {
-        engine = "ruby";
-        version = "2.4";
-      }
-      {
-        engine = "ruby";
-        version = "2.5";
-      }
-      {
-        engine = "ruby";
-        version = "2.5";
-      }
-      {
-        engine = "ruby";
-        version = "2.6";
-      }
-      {
-        engine = "ruby";
-        version = "2.6";
-      }
-    ];
+    platforms = [ ];
     source = {
       path = ./.;
       type = "path";
     };
-    version = "1.3.10";
+    version = "1.5.0";
   };
   anystyle-data = {
     groups = [ "default" ];
-    platforms = [
-      {
-        engine = "maglev";
-      }
-      {
-        engine = "maglev";
-      }
-      {
-        engine = "maglev";
-        version = "1.8";
-      }
-      {
-        engine = "maglev";
-        version = "1.8";
-      }
-      {
-        engine = "maglev";
-        version = "1.9";
-      }
-      {
-        engine = "maglev";
-        version = "1.9";
-      }
-      {
-        engine = "maglev";
-        version = "2.0";
-      }
-      {
-        engine = "maglev";
-        version = "2.0";
-      }
-      {
-        engine = "maglev";
-        version = "2.1";
-      }
-      {
-        engine = "maglev";
-        version = "2.1";
-      }
-      {
-        engine = "maglev";
-        version = "2.2";
-      }
-      {
-        engine = "maglev";
-        version = "2.2";
-      }
-      {
-        engine = "maglev";
-        version = "2.3";
-      }
-      {
-        engine = "maglev";
-        version = "2.3";
-      }
-      {
-        engine = "maglev";
-        version = "2.4";
-      }
-      {
-        engine = "maglev";
-        version = "2.4";
-      }
-      {
-        engine = "maglev";
-        version = "2.5";
-      }
-      {
-        engine = "maglev";
-        version = "2.5";
-      }
-      {
-        engine = "maglev";
-        version = "2.6";
-      }
-      {
-        engine = "maglev";
-        version = "2.6";
-      }
-      {
-        engine = "rbx";
-      }
-      {
-        engine = "rbx";
-      }
-      {
-        engine = "rbx";
-        version = "1.8";
-      }
-      {
-        engine = "rbx";
-        version = "1.9";
-      }
-      {
-        engine = "rbx";
-        version = "2.0";
-      }
-      {
-        engine = "rbx";
-        version = "2.1";
-      }
-      {
-        engine = "rbx";
-        version = "2.2";
-      }
-      {
-        engine = "rbx";
-        version = "2.3";
-      }
-      {
-        engine = "rbx";
-        version = "2.4";
-      }
-      {
-        engine = "rbx";
-        version = "2.5";
-      }
-      {
-        engine = "rbx";
-        version = "2.6";
-      }
-      {
-        engine = "ruby";
-      }
-      {
-        engine = "ruby";
-      }
-      {
-        engine = "ruby";
-      }
-      {
-        engine = "ruby";
-        version = "1.8";
-      }
-      {
-        engine = "ruby";
-        version = "1.8";
-      }
-      {
-        engine = "ruby";
-        version = "1.9";
-      }
-      {
-        engine = "ruby";
-        version = "1.9";
-      }
-      {
-        engine = "ruby";
-        version = "2.0";
-      }
-      {
-        engine = "ruby";
-        version = "2.0";
-      }
-      {
-        engine = "ruby";
-        version = "2.1";
-      }
-      {
-        engine = "ruby";
-        version = "2.1";
-      }
-      {
-        engine = "ruby";
-        version = "2.2";
-      }
-      {
-        engine = "ruby";
-        version = "2.2";
-      }
-      {
-        engine = "ruby";
-        version = "2.3";
-      }
-      {
-        engine = "ruby";
-        version = "2.3";
-      }
-      {
-        engine = "ruby";
-        version = "2.4";
-      }
-      {
-        engine = "ruby";
-        version = "2.4";
-      }
-      {
-        engine = "ruby";
-        version = "2.5";
-      }
-      {
-        engine = "ruby";
-        version = "2.5";
-      }
-      {
-        engine = "ruby";
-        version = "2.6";
-      }
-      {
-        engine = "ruby";
-        version = "2.6";
-      }
-    ];
+    platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1ry6836mq48d85hjcfp7xiw0yk3ivpiwjvmdwv5jag30ijfyaccy";
+      sha256 = "0l28mxgcfdbcrb4w0vn293spwxff9ahcmxfs5cws2yq0w5x656y4";
       type = "gem";
     };
-    version = "1.2.0";
+    version = "1.3.0";
   };
   bibtex-ruby = {
-    dependencies = [ "latex-decode" ];
-    groups = [
-      "default"
-      "development"
-      "test"
-    ];
-    platforms = [
-      {
-        engine = "maglev";
-      }
-      {
-        engine = "maglev";
-      }
-      {
-        engine = "maglev";
-        version = "1.8";
-      }
-      {
-        engine = "maglev";
-        version = "1.8";
-      }
-      {
-        engine = "maglev";
-        version = "1.9";
-      }
-      {
-        engine = "maglev";
-        version = "1.9";
-      }
-      {
-        engine = "maglev";
-        version = "2.0";
-      }
-      {
-        engine = "maglev";
-        version = "2.0";
-      }
-      {
-        engine = "maglev";
-        version = "2.1";
-      }
-      {
-        engine = "maglev";
-        version = "2.1";
-      }
-      {
-        engine = "maglev";
-        version = "2.2";
-      }
-      {
-        engine = "maglev";
-        version = "2.2";
-      }
-      {
-        engine = "maglev";
-        version = "2.3";
-      }
-      {
-        engine = "maglev";
-        version = "2.3";
-      }
-      {
-        engine = "maglev";
-        version = "2.4";
-      }
-      {
-        engine = "maglev";
-        version = "2.4";
-      }
-      {
-        engine = "maglev";
-        version = "2.5";
-      }
-      {
-        engine = "maglev";
-        version = "2.5";
-      }
-      {
-        engine = "maglev";
-        version = "2.6";
-      }
-      {
-        engine = "maglev";
-        version = "2.6";
-      }
-      {
-        engine = "rbx";
-      }
-      {
-        engine = "rbx";
-      }
-      {
-        engine = "rbx";
-        version = "1.8";
-      }
-      {
-        engine = "rbx";
-        version = "1.9";
-      }
-      {
-        engine = "rbx";
-        version = "2.0";
-      }
-      {
-        engine = "rbx";
-        version = "2.1";
-      }
-      {
-        engine = "rbx";
-        version = "2.2";
-      }
-      {
-        engine = "rbx";
-        version = "2.3";
-      }
-      {
-        engine = "rbx";
-        version = "2.4";
-      }
-      {
-        engine = "rbx";
-        version = "2.5";
-      }
-      {
-        engine = "rbx";
-        version = "2.6";
-      }
-      {
-        engine = "ruby";
-      }
-      {
-        engine = "ruby";
-      }
-      {
-        engine = "ruby";
-      }
-      {
-        engine = "ruby";
-        version = "1.8";
-      }
-      {
-        engine = "ruby";
-        version = "1.8";
-      }
-      {
-        engine = "ruby";
-        version = "1.9";
-      }
-      {
-        engine = "ruby";
-        version = "1.9";
-      }
-      {
-        engine = "ruby";
-        version = "2.0";
-      }
-      {
-        engine = "ruby";
-        version = "2.0";
-      }
-      {
-        engine = "ruby";
-        version = "2.1";
-      }
-      {
-        engine = "ruby";
-        version = "2.1";
-      }
-      {
-        engine = "ruby";
-        version = "2.2";
-      }
-      {
-        engine = "ruby";
-        version = "2.2";
-      }
-      {
-        engine = "ruby";
-        version = "2.3";
-      }
-      {
-        engine = "ruby";
-        version = "2.3";
-      }
-      {
-        engine = "ruby";
-        version = "2.4";
-      }
-      {
-        engine = "ruby";
-        version = "2.4";
-      }
-      {
-        engine = "ruby";
-        version = "2.5";
-      }
-      {
-        engine = "ruby";
-        version = "2.5";
-      }
-      {
-        engine = "ruby";
-        version = "2.6";
-      }
-      {
-        engine = "ruby";
-        version = "2.6";
-      }
+    dependencies = [
+      "latex-decode"
+      "racc"
     ];
+    groups = [ "extra" ];
+    platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "00zwmmmjrbrxhajdvn1d4rnv2qw00arcj021cwyx3hl6dsv22l2w";
+      sha256 = "1ggx2j1gi46f1a6p45l1abk3nryfg1pj0cdlyrnilnqqpr1cfc96";
       type = "gem";
     };
-    version = "5.1.4";
+    version = "6.1.0";
   };
   builder = {
     groups = [ "default" ];
-    platforms = [
-      {
-        engine = "maglev";
-      }
-      {
-        engine = "maglev";
-      }
-      {
-        engine = "maglev";
-        version = "1.8";
-      }
-      {
-        engine = "maglev";
-        version = "1.8";
-      }
-      {
-        engine = "maglev";
-        version = "1.9";
-      }
-      {
-        engine = "maglev";
-        version = "1.9";
-      }
-      {
-        engine = "maglev";
-        version = "2.0";
-      }
-      {
-        engine = "maglev";
-        version = "2.0";
-      }
-      {
-        engine = "maglev";
-        version = "2.1";
-      }
-      {
-        engine = "maglev";
-        version = "2.1";
-      }
-      {
-        engine = "maglev";
-        version = "2.2";
-      }
-      {
-        engine = "maglev";
-        version = "2.2";
-      }
-      {
-        engine = "maglev";
-        version = "2.3";
-      }
-      {
-        engine = "maglev";
-        version = "2.3";
-      }
-      {
-        engine = "maglev";
-        version = "2.4";
-      }
-      {
-        engine = "maglev";
-        version = "2.4";
-      }
-      {
-        engine = "maglev";
-        version = "2.5";
-      }
-      {
-        engine = "maglev";
-        version = "2.5";
-      }
-      {
-        engine = "maglev";
-        version = "2.6";
-      }
-      {
-        engine = "maglev";
-        version = "2.6";
-      }
-      {
-        engine = "rbx";
-      }
-      {
-        engine = "rbx";
-      }
-      {
-        engine = "rbx";
-        version = "1.8";
-      }
-      {
-        engine = "rbx";
-        version = "1.9";
-      }
-      {
-        engine = "rbx";
-        version = "2.0";
-      }
-      {
-        engine = "rbx";
-        version = "2.1";
-      }
-      {
-        engine = "rbx";
-        version = "2.2";
-      }
-      {
-        engine = "rbx";
-        version = "2.3";
-      }
-      {
-        engine = "rbx";
-        version = "2.4";
-      }
-      {
-        engine = "rbx";
-        version = "2.5";
-      }
-      {
-        engine = "rbx";
-        version = "2.6";
-      }
-      {
-        engine = "ruby";
-      }
-      {
-        engine = "ruby";
-      }
-      {
-        engine = "ruby";
-      }
-      {
-        engine = "ruby";
-        version = "1.8";
-      }
-      {
-        engine = "ruby";
-        version = "1.8";
-      }
-      {
-        engine = "ruby";
-        version = "1.9";
-      }
-      {
-        engine = "ruby";
-        version = "1.9";
-      }
-      {
-        engine = "ruby";
-        version = "2.0";
-      }
-      {
-        engine = "ruby";
-        version = "2.0";
-      }
-      {
-        engine = "ruby";
-        version = "2.1";
-      }
-      {
-        engine = "ruby";
-        version = "2.1";
-      }
-      {
-        engine = "ruby";
-        version = "2.2";
-      }
-      {
-        engine = "ruby";
-        version = "2.2";
-      }
-      {
-        engine = "ruby";
-        version = "2.3";
-      }
-      {
-        engine = "ruby";
-        version = "2.3";
-      }
-      {
-        engine = "ruby";
-        version = "2.4";
-      }
-      {
-        engine = "ruby";
-        version = "2.4";
-      }
-      {
-        engine = "ruby";
-        version = "2.5";
-      }
-      {
-        engine = "ruby";
-        version = "2.5";
-      }
-      {
-        engine = "ruby";
-        version = "2.6";
-      }
-      {
-        engine = "ruby";
-        version = "2.6";
-      }
-    ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "045wzckxpwcqzrjr353cxnyaxgf0qg22jh00dcx7z38cys5g1jlr";
-      type = "gem";
-    };
-    version = "3.2.4";
-  };
-  byebug = {
-    groups = [ "debug" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0nx3yjf4xzdgb8jkmk2344081gqr22pgjqnmjg2q64mj5d6r9194";
-      type = "gem";
-    };
-    version = "11.1.3";
-  };
-  citeproc = {
-    dependencies = [ "namae" ];
-    groups = [
-      "development"
-      "test"
-    ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "13vl5sjmksk5a8kjcqnjxh7kn9gn1n4f9p1rvqfgsfhs54p0m6l2";
+      sha256 = "0pw3r2lyagsxkm71bf44v5b74f7l9r7di22brbyji9fwz791hya9";
       type = "gem";
     };
-    version = "1.0.10";
+    version = "3.3.0";
   };
-  concurrent-ruby = {
+  date = {
     groups = [
+      "debug"
       "default"
-      "development"
-      "test"
+      "extra"
     ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1vnxrbhi7cq3p4y2v9iwd10v1c7l15is4var14hwnb2jip4fyjzz";
+      sha256 = "0kz6mc4b9m49iaans6cbx031j9y7ldghpi5fzsdh0n3ixwa8w9mz";
       type = "gem";
     };
-    version = "1.1.7";
+    version = "3.4.1";
   };
-  diff-lcs = {
-    groups = [
-      "default"
-      "development"
-      "test"
+  debug = {
+    dependencies = [
+      "irb"
+      "reline"
     ];
+    groups = [ "debug" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0m925b8xc6kbpnif9dldna24q1szg4mk0fvszrki837pfn46afmz";
+      sha256 = "1977s95s9ns6mpbhg68pg6ggnpxxf8wly4244ihrx5vm92kqrqhi";
       type = "gem";
     };
-    version = "1.4.4";
+    version = "1.10.0";
   };
-  docile = {
+  erb = {
     groups = [
-      "coverage"
+      "debug"
       "default"
     ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0qrwiyagxzl8zlx3dafb0ay8l14ib7imb2rsmx70i5cp420v8gif";
+      sha256 = "08rc8pzri3g7c85c76x84j05hkk12jvalrm2m3n97k1n7f03j13n";
       type = "gem";
     };
-    version = "1.3.2";
-  };
-  edtf = {
-    dependencies = [ "activesupport" ];
-    groups = [
-      "development"
-      "test"
-    ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0xknzamagsx68iq7zdiswr077sxirig77yggbcsw51m8365ajzpc";
-      type = "gem";
-    };
-    version = "3.0.5";
+    version = "5.0.1";
   };
   gli = {
+    dependencies = [ "ostruct" ];
     groups = [ "default" ];
-    platforms = [
-      {
-        engine = "maglev";
-      }
-      {
-        engine = "maglev";
-      }
-      {
-        engine = "maglev";
-        version = "1.8";
-      }
-      {
-        engine = "maglev";
-        version = "1.8";
-      }
-      {
-        engine = "maglev";
-        version = "1.9";
-      }
-      {
-        engine = "maglev";
-        version = "1.9";
-      }
-      {
-        engine = "maglev";
-        version = "2.0";
-      }
-      {
-        engine = "maglev";
-        version = "2.0";
-      }
-      {
-        engine = "maglev";
-        version = "2.1";
-      }
-      {
-        engine = "maglev";
-        version = "2.1";
-      }
-      {
-        engine = "maglev";
-        version = "2.2";
-      }
-      {
-        engine = "maglev";
-        version = "2.2";
-      }
-      {
-        engine = "maglev";
-        version = "2.3";
-      }
-      {
-        engine = "maglev";
-        version = "2.3";
-      }
-      {
-        engine = "maglev";
-        version = "2.4";
-      }
-      {
-        engine = "maglev";
-        version = "2.4";
-      }
-      {
-        engine = "maglev";
-        version = "2.5";
-      }
-      {
-        engine = "maglev";
-        version = "2.5";
-      }
-      {
-        engine = "maglev";
-        version = "2.6";
-      }
-      {
-        engine = "maglev";
-        version = "2.6";
-      }
-      {
-        engine = "rbx";
-      }
-      {
-        engine = "rbx";
-      }
-      {
-        engine = "rbx";
-        version = "1.8";
-      }
-      {
-        engine = "rbx";
-        version = "1.9";
-      }
-      {
-        engine = "rbx";
-        version = "2.0";
-      }
-      {
-        engine = "rbx";
-        version = "2.1";
-      }
-      {
-        engine = "rbx";
-        version = "2.2";
-      }
-      {
-        engine = "rbx";
-        version = "2.3";
-      }
-      {
-        engine = "rbx";
-        version = "2.4";
-      }
-      {
-        engine = "rbx";
-        version = "2.5";
-      }
-      {
-        engine = "rbx";
-        version = "2.6";
-      }
-      {
-        engine = "ruby";
-      }
-      {
-        engine = "ruby";
-      }
-      {
-        engine = "ruby";
-      }
-      {
-        engine = "ruby";
-        version = "1.8";
-      }
-      {
-        engine = "ruby";
-        version = "1.8";
-      }
-      {
-        engine = "ruby";
-        version = "1.9";
-      }
-      {
-        engine = "ruby";
-        version = "1.9";
-      }
-      {
-        engine = "ruby";
-        version = "2.0";
-      }
-      {
-        engine = "ruby";
-        version = "2.0";
-      }
-      {
-        engine = "ruby";
-        version = "2.1";
-      }
-      {
-        engine = "ruby";
-        version = "2.1";
-      }
-      {
-        engine = "ruby";
-        version = "2.2";
-      }
-      {
-        engine = "ruby";
-        version = "2.2";
-      }
-      {
-        engine = "ruby";
-        version = "2.3";
-      }
-      {
-        engine = "ruby";
-        version = "2.3";
-      }
-      {
-        engine = "ruby";
-        version = "2.4";
-      }
-      {
-        engine = "ruby";
-        version = "2.4";
-      }
-      {
-        engine = "ruby";
-        version = "2.5";
-      }
-      {
-        engine = "ruby";
-        version = "2.5";
-      }
-      {
-        engine = "ruby";
-        version = "2.6";
-      }
-      {
-        engine = "ruby";
-        version = "2.6";
-      }
-    ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0q598mvl20isn3ja1ya0p72svmqwx3m6fjp5slnv0b2c5mh0ahvv";
-      type = "gem";
-    };
-    version = "2.19.2";
-  };
-  gnuplot = {
-    groups = [ "profile" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1cvb84lahhy6qxkkgg0pfk9b85qrb1by2p3jlpqgczl6am58vhnj";
+      sha256 = "1c2x5wh3d3mz8vg5bs7c5is0zvc56j6a2b4biv5z1w5hi1n8s3jq";
       type = "gem";
     };
-    version = "2.6.2";
+    version = "2.22.2";
   };
-  i18n = {
-    dependencies = [ "concurrent-ruby" ];
+  io-console = {
     groups = [
+      "debug"
       "default"
-      "development"
-      "test"
     ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "153sx77p16vawrs4qpkv7qlzf9v5fks4g7xqcj1dwk40i6g7rfzk";
+      sha256 = "18pgvl7lfjpichdfh1g50rpz0zpaqrpr52ybn9liv1v9pjn9ysnd";
       type = "gem";
     };
-    version = "1.8.5";
+    version = "0.8.0";
   };
-  language_detector = {
-    groups = [
-      "development"
-      "test"
+  irb = {
+    dependencies = [
+      "pp"
+      "rdoc"
+      "reline"
     ];
-    platforms = [ ];
-    source = {
-      fetchSubmodules = false;
-      rev = "89102790194150b3a8110ce691f9989b8ce70f8d";
-      sha256 = "0wxs9i0wqmwysrz1c1i85i4f670m217y12rj5slcmd1y4ylsmvyi";
-      type = "git";
-      url = "https://github.com/feedbackmine/language_detector.git";
-    };
-    version = "0.1.2";
-  };
-  latex-decode = {
     groups = [
+      "debug"
       "default"
-      "development"
-      "test"
-    ];
-    platforms = [
-      {
-        engine = "maglev";
-      }
-      {
-        engine = "maglev";
-      }
-      {
-        engine = "maglev";
-        version = "1.8";
-      }
-      {
-        engine = "maglev";
-        version = "1.8";
-      }
-      {
-        engine = "maglev";
-        version = "1.9";
-      }
-      {
-        engine = "maglev";
-        version = "1.9";
-      }
-      {
-        engine = "maglev";
-        version = "2.0";
-      }
-      {
-        engine = "maglev";
-        version = "2.0";
-      }
-      {
-        engine = "maglev";
-        version = "2.1";
-      }
-      {
-        engine = "maglev";
-        version = "2.1";
-      }
-      {
-        engine = "maglev";
-        version = "2.2";
-      }
-      {
-        engine = "maglev";
-        version = "2.2";
-      }
-      {
-        engine = "maglev";
-        version = "2.3";
-      }
-      {
-        engine = "maglev";
-        version = "2.3";
-      }
-      {
-        engine = "maglev";
-        version = "2.4";
-      }
-      {
-        engine = "maglev";
-        version = "2.4";
-      }
-      {
-        engine = "maglev";
-        version = "2.5";
-      }
-      {
-        engine = "maglev";
-        version = "2.5";
-      }
-      {
-        engine = "maglev";
-        version = "2.6";
-      }
-      {
-        engine = "maglev";
-        version = "2.6";
-      }
-      {
-        engine = "rbx";
-      }
-      {
-        engine = "rbx";
-      }
-      {
-        engine = "rbx";
-        version = "1.8";
-      }
-      {
-        engine = "rbx";
-        version = "1.9";
-      }
-      {
-        engine = "rbx";
-        version = "2.0";
-      }
-      {
-        engine = "rbx";
-        version = "2.1";
-      }
-      {
-        engine = "rbx";
-        version = "2.2";
-      }
-      {
-        engine = "rbx";
-        version = "2.3";
-      }
-      {
-        engine = "rbx";
-        version = "2.4";
-      }
-      {
-        engine = "rbx";
-        version = "2.5";
-      }
-      {
-        engine = "rbx";
-        version = "2.6";
-      }
-      {
-        engine = "ruby";
-      }
-      {
-        engine = "ruby";
-      }
-      {
-        engine = "ruby";
-      }
-      {
-        engine = "ruby";
-        version = "1.8";
-      }
-      {
-        engine = "ruby";
-        version = "1.8";
-      }
-      {
-        engine = "ruby";
-        version = "1.9";
-      }
-      {
-        engine = "ruby";
-        version = "1.9";
-      }
-      {
-        engine = "ruby";
-        version = "2.0";
-      }
-      {
-        engine = "ruby";
-        version = "2.0";
-      }
-      {
-        engine = "ruby";
-        version = "2.1";
-      }
-      {
-        engine = "ruby";
-        version = "2.1";
-      }
-      {
-        engine = "ruby";
-        version = "2.2";
-      }
-      {
-        engine = "ruby";
-        version = "2.2";
-      }
-      {
-        engine = "ruby";
-        version = "2.3";
-      }
-      {
-        engine = "ruby";
-        version = "2.3";
-      }
-      {
-        engine = "ruby";
-        version = "2.4";
-      }
-      {
-        engine = "ruby";
-        version = "2.4";
-      }
-      {
-        engine = "ruby";
-        version = "2.5";
-      }
-      {
-        engine = "ruby";
-        version = "2.5";
-      }
-      {
-        engine = "ruby";
-        version = "2.6";
-      }
-      {
-        engine = "ruby";
-        version = "2.6";
-      }
     ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0dqanr69as05vdyp9gx9737w3g44rhyk7x96bh9x01fnf1yalyzd";
-      type = "gem";
-    };
-    version = "0.3.1";
-  };
-  lmdb = {
-    groups = [ "extra" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0qk2ycgyyk052dvbgik35mr4n9im4k1j6v7anbjqhx52y5f07sfg";
+      sha256 = "1fpxa2m83rb7xlzs57daqwnzqjmz6j35xr7zb15s73975sak4br2";
       type = "gem";
     };
-    version = "0.5.3";
+    version = "1.15.2";
   };
-  minitest = {
+  latex-decode = {
     groups = [
       "default"
-      "development"
-      "test"
+      "extra"
     ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "09bz9nsznxgaf06cx3b5z71glgl0hdw469gqx3w7bqijgrb55p5g";
+      sha256 = "1y5xn3zwghpqr6lvs4s0mn5knms8zw3zk7jb58zkkiagb386nq72";
       type = "gem";
     };
-    version = "5.14.1";
+    version = "0.4.0";
   };
   namae = {
+    dependencies = [ "racc" ];
     groups = [
       "default"
-      "development"
-      "test"
-    ];
-    platforms = [
-      {
-        engine = "maglev";
-      }
-      {
-        engine = "maglev";
-      }
-      {
-        engine = "maglev";
-        version = "1.8";
-      }
-      {
-        engine = "maglev";
-        version = "1.8";
-      }
-      {
-        engine = "maglev";
-        version = "1.9";
-      }
-      {
-        engine = "maglev";
-        version = "1.9";
-      }
-      {
-        engine = "maglev";
-        version = "2.0";
-      }
-      {
-        engine = "maglev";
-        version = "2.0";
-      }
-      {
-        engine = "maglev";
-        version = "2.1";
-      }
-      {
-        engine = "maglev";
-        version = "2.1";
-      }
-      {
-        engine = "maglev";
-        version = "2.2";
-      }
-      {
-        engine = "maglev";
-        version = "2.2";
-      }
-      {
-        engine = "maglev";
-        version = "2.3";
-      }
-      {
-        engine = "maglev";
-        version = "2.3";
-      }
-      {
-        engine = "maglev";
-        version = "2.4";
-      }
-      {
-        engine = "maglev";
-        version = "2.4";
-      }
-      {
-        engine = "maglev";
-        version = "2.5";
-      }
-      {
-        engine = "maglev";
-        version = "2.5";
-      }
-      {
-        engine = "maglev";
-        version = "2.6";
-      }
-      {
-        engine = "maglev";
-        version = "2.6";
-      }
-      {
-        engine = "rbx";
-      }
-      {
-        engine = "rbx";
-      }
-      {
-        engine = "rbx";
-        version = "1.8";
-      }
-      {
-        engine = "rbx";
-        version = "1.9";
-      }
-      {
-        engine = "rbx";
-        version = "2.0";
-      }
-      {
-        engine = "rbx";
-        version = "2.1";
-      }
-      {
-        engine = "rbx";
-        version = "2.2";
-      }
-      {
-        engine = "rbx";
-        version = "2.3";
-      }
-      {
-        engine = "rbx";
-        version = "2.4";
-      }
-      {
-        engine = "rbx";
-        version = "2.5";
-      }
-      {
-        engine = "rbx";
-        version = "2.6";
-      }
-      {
-        engine = "ruby";
-      }
-      {
-        engine = "ruby";
-      }
-      {
-        engine = "ruby";
-      }
-      {
-        engine = "ruby";
-        version = "1.8";
-      }
-      {
-        engine = "ruby";
-        version = "1.8";
-      }
-      {
-        engine = "ruby";
-        version = "1.9";
-      }
-      {
-        engine = "ruby";
-        version = "1.9";
-      }
-      {
-        engine = "ruby";
-        version = "2.0";
-      }
-      {
-        engine = "ruby";
-        version = "2.0";
-      }
-      {
-        engine = "ruby";
-        version = "2.1";
-      }
-      {
-        engine = "ruby";
-        version = "2.1";
-      }
-      {
-        engine = "ruby";
-        version = "2.2";
-      }
-      {
-        engine = "ruby";
-        version = "2.2";
-      }
-      {
-        engine = "ruby";
-        version = "2.3";
-      }
-      {
-        engine = "ruby";
-        version = "2.3";
-      }
-      {
-        engine = "ruby";
-        version = "2.4";
-      }
-      {
-        engine = "ruby";
-        version = "2.4";
-      }
-      {
-        engine = "ruby";
-        version = "2.5";
-      }
-      {
-        engine = "ruby";
-        version = "2.5";
-      }
-      {
-        engine = "ruby";
-        version = "2.6";
-      }
-      {
-        engine = "ruby";
-        version = "2.6";
-      }
+      "extra"
     ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "00w0dgvmdy8lw2b5q9zvhqd5k98a192vdmka96qngi9cvnsh5snw";
-      type = "gem";
-    };
-    version = "1.0.1";
-  };
-  rake = {
-    groups = [
-      "development"
-      "test"
-    ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0w6qza25bq1s825faaglkx1k6d59aiyjjk3yw3ip5sb463mhhai9";
-      type = "gem";
-    };
-    version = "13.0.1";
-  };
-  redis = {
-    groups = [ "extra" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "19hm66kw5vx1lmlh8bj7rxlddyj0vfp11ajw9njhrmn8173d0vb5";
-      type = "gem";
-    };
-    version = "4.2.1";
-  };
-  redis-namespace = {
-    dependencies = [ "redis" ];
-    groups = [ "extra" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "05i6s898z5w31z385cba1683pgg5nnmj4m686cbravg7j4pgbcgv";
+      sha256 = "17fmp6p74ai2w984xayv3kz2nh44w81hqqvn4cfrim3g115wwh9m";
       type = "gem";
     };
-    version = "1.8.0";
+    version = "1.2.0";
   };
-  rspec = {
-    dependencies = [
-      "rspec-core"
-      "rspec-expectations"
-      "rspec-mocks"
-    ];
-    groups = [
-      "development"
-      "test"
-    ];
+  ostruct = {
+    groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1hzsig4pi9ybr0xl5540m1swiyxa74c8h09225y5sdh2rjkkg84h";
+      sha256 = "05xqijcf80sza5pnlp1c8whdaay8x5dc13214ngh790zrizgp8q9";
       type = "gem";
     };
-    version = "3.9.0";
+    version = "0.6.1";
   };
-  rspec-core = {
-    dependencies = [ "rspec-support" ];
+  pp = {
+    dependencies = [ "prettyprint" ];
     groups = [
+      "debug"
       "default"
-      "development"
-      "test"
     ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1xndkv5cz763wh30x7hdqw6k7zs8xfh0f86amra9agwn44pcqs0y";
+      sha256 = "1zxnfxjni0r9l2x42fyq0sqpnaf5nakjbap8irgik4kg1h9c6zll";
       type = "gem";
     };
-    version = "3.9.2";
+    version = "0.6.2";
   };
-  rspec-expectations = {
-    dependencies = [
-      "diff-lcs"
-      "rspec-support"
-    ];
+  prettyprint = {
     groups = [
+      "debug"
       "default"
-      "development"
-      "test"
     ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1bxkv25qmy39jqrdx35bfgw00g24qkssail9jlljm7hywbqvr9bb";
+      sha256 = "14zicq3plqi217w6xahv7b8f7aj5kpxv1j1w98344ix9h5ay3j9b";
       type = "gem";
     };
-    version = "3.9.2";
+    version = "0.2.0";
   };
-  rspec-mocks = {
+  psych = {
     dependencies = [
-      "diff-lcs"
-      "rspec-support"
+      "date"
+      "stringio"
     ];
     groups = [
+      "debug"
       "default"
-      "development"
-      "test"
     ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "19vmdqym1v2g1zbdnq37zwmyj87y9yc9ijwc8js55igvbb9hx0mr";
+      sha256 = "0vii1xc7x81hicdbp7dlllhmbw5w3jy20shj696n0vfbbnm2hhw1";
       type = "gem";
     };
-    version = "3.9.1";
+    version = "5.2.6";
   };
-  rspec-support = {
+  racc = {
     groups = [
       "default"
-      "development"
-      "test"
+      "extra"
     ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0dandh2fy1dfkjk8jf9v4azbbma6968bhh06hddv0yqqm8108jir";
-      type = "gem";
-    };
-    version = "3.9.3";
-  };
-  ruby-prof = {
-    groups = [ "profile" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "12cd91m08ih0imfpy4k87618hd4mhyz291a6bx2hcskza4nf6d27";
+      sha256 = "0byn0c9nkahsl93y9ln5bysq4j31q8xkf2ws42swighxd4lnjzsa";
       type = "gem";
     };
-    version = "1.4.1";
+    version = "1.8.1";
   };
-  simplecov = {
+  rdoc = {
     dependencies = [
-      "docile"
-      "simplecov-html"
+      "erb"
+      "psych"
     ];
-    groups = [ "coverage" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "1b082xrklq6k755cc3rzpnfdjv5338rlky9him36jasw8s9q68mr";
-      type = "gem";
-    };
-    version = "0.19.0";
-  };
-  simplecov-html = {
     groups = [
-      "coverage"
+      "debug"
       "default"
     ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1v7b4mf7njw8kv4ghl4q7mwz3q0flbld7v8blp4m4m3n3aq11bn9";
+      sha256 = "1nyp5vc9nm46nc3aq58f2lackgbip4ynxmznzi1qg6qjsxcdwiic";
       type = "gem";
     };
-    version = "0.12.2";
+    version = "6.14.0";
   };
-  thread_safe = {
+  reline = {
+    dependencies = [ "io-console" ];
     groups = [
+      "debug"
       "default"
-      "development"
-      "test"
     ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0nmhcgq6cgz44srylra07bmaw99f5271l0dpsvl5f75m44l0gmwy";
+      sha256 = "1yvm0svcdk6377ng6l00g39ldkjijbqg4whdg2zcsa8hrgbwkz0s";
       type = "gem";
     };
-    version = "0.3.6";
+    version = "0.6.1";
   };
-  tzinfo = {
-    dependencies = [ "thread_safe" ];
-    groups = [
-      "default"
-      "development"
-      "test"
-    ];
+  rexml = {
+    groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1i3jh086w1kbdj3k5l60lc3nwbanmzdf8yjj3mlrx9b2gjjxhi9r";
+      sha256 = "1jmbf6lf7pcyacpb939xjjpn1f84c3nw83dy3p1lwjx0l2ljfif7";
       type = "gem";
     };
-    version = "1.2.7";
+    version = "3.4.1";
   };
-  unicode-scripts = {
+  stringio = {
     groups = [
-      "development"
-      "test"
+      "debug"
+      "default"
+      "extra"
     ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "04xfy4f61xf7qnbfa68aqscmyxk7wx3swn571cijsfqalhz8swjg";
+      sha256 = "1yh78pg6lm28c3k0pfd2ipskii1fsraq46m6zjs5yc9a4k5vfy2v";
       type = "gem";
     };
-    version = "1.6.0";
+    version = "3.1.7";
   };
   wapiti = {
-    dependencies = [ "builder" ];
-    groups = [ "default" ];
-    platforms = [
-      {
-        engine = "maglev";
-      }
-      {
-        engine = "maglev";
-      }
-      {
-        engine = "maglev";
-        version = "1.8";
-      }
-      {
-        engine = "maglev";
-        version = "1.8";
-      }
-      {
-        engine = "maglev";
-        version = "1.9";
-      }
-      {
-        engine = "maglev";
-        version = "1.9";
-      }
-      {
-        engine = "maglev";
-        version = "2.0";
-      }
-      {
-        engine = "maglev";
-        version = "2.0";
-      }
-      {
-        engine = "maglev";
-        version = "2.1";
-      }
-      {
-        engine = "maglev";
-        version = "2.1";
-      }
-      {
-        engine = "maglev";
-        version = "2.2";
-      }
-      {
-        engine = "maglev";
-        version = "2.2";
-      }
-      {
-        engine = "maglev";
-        version = "2.3";
-      }
-      {
-        engine = "maglev";
-        version = "2.3";
-      }
-      {
-        engine = "maglev";
-        version = "2.4";
-      }
-      {
-        engine = "maglev";
-        version = "2.4";
-      }
-      {
-        engine = "maglev";
-        version = "2.5";
-      }
-      {
-        engine = "maglev";
-        version = "2.5";
-      }
-      {
-        engine = "maglev";
-        version = "2.6";
-      }
-      {
-        engine = "maglev";
-        version = "2.6";
-      }
-      {
-        engine = "rbx";
-      }
-      {
-        engine = "rbx";
-      }
-      {
-        engine = "rbx";
-        version = "1.8";
-      }
-      {
-        engine = "rbx";
-        version = "1.9";
-      }
-      {
-        engine = "rbx";
-        version = "2.0";
-      }
-      {
-        engine = "rbx";
-        version = "2.1";
-      }
-      {
-        engine = "rbx";
-        version = "2.2";
-      }
-      {
-        engine = "rbx";
-        version = "2.3";
-      }
-      {
-        engine = "rbx";
-        version = "2.4";
-      }
-      {
-        engine = "rbx";
-        version = "2.5";
-      }
-      {
-        engine = "rbx";
-        version = "2.6";
-      }
-      {
-        engine = "ruby";
-      }
-      {
-        engine = "ruby";
-      }
-      {
-        engine = "ruby";
-      }
-      {
-        engine = "ruby";
-        version = "1.8";
-      }
-      {
-        engine = "ruby";
-        version = "1.8";
-      }
-      {
-        engine = "ruby";
-        version = "1.9";
-      }
-      {
-        engine = "ruby";
-        version = "1.9";
-      }
-      {
-        engine = "ruby";
-        version = "2.0";
-      }
-      {
-        engine = "ruby";
-        version = "2.0";
-      }
-      {
-        engine = "ruby";
-        version = "2.1";
-      }
-      {
-        engine = "ruby";
-        version = "2.1";
-      }
-      {
-        engine = "ruby";
-        version = "2.2";
-      }
-      {
-        engine = "ruby";
-        version = "2.2";
-      }
-      {
-        engine = "ruby";
-        version = "2.3";
-      }
-      {
-        engine = "ruby";
-        version = "2.3";
-      }
-      {
-        engine = "ruby";
-        version = "2.4";
-      }
-      {
-        engine = "ruby";
-        version = "2.4";
-      }
-      {
-        engine = "ruby";
-        version = "2.5";
-      }
-      {
-        engine = "ruby";
-        version = "2.5";
-      }
-      {
-        engine = "ruby";
-        version = "2.6";
-      }
-      {
-        engine = "ruby";
-        version = "2.6";
-      }
-    ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "1aw2l759cfmii9a67pn8pswip11v08nabkzm825mrmxa6r91izqs";
-      type = "gem";
-    };
-    version = "1.0.7";
-  };
-  yard = {
-    groups = [ "extra" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "126m49mvh4lbvlvrprq7xj2vjixbq3xqr8dwr089vadvs0rkn4rd";
-      type = "gem";
-    };
-    version = "0.9.25";
-  };
-  zeitwerk = {
-    groups = [
-      "default"
-      "development"
-      "test"
+    dependencies = [
+      "builder"
+      "rexml"
     ];
+    groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0jvn50k76kl14fpymk4hdsf9sk00jl84yxzl783xhnw4dicp0m0k";
+      sha256 = "19bh7nb05pbkix43i7alfg8pzcqid31q5q0g06x2my7gcj79nhad";
       type = "gem";
     };
-    version = "2.4.0";
+    version = "2.1.0";
   };
 }
