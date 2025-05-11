From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] asciidoctor: Migrate asciidoctor to by-name
Date: Sun, 11 May 2025 15:25:30 +0000
Message-ID: <406200.patch.c61984c9be07@nixpkgs.nixlore.dev>
In-Reply-To: <406200@nixpkgs.nixlore.dev>
References: <406200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406200/commits/c61984c9be077aeb7782b74e2095b1d4ac462676
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../as/asciidoctor-with-extensions/Gemfile    |  14 +
 .../asciidoctor-with-extensions/Gemfile.lock  | 154 ++++
 .../as/asciidoctor-with-extensions/gemset.nix | 706 ++++++++++++++++++
 .../asciidoctor-with-extensions/package.nix   |  46 ++
 pkgs/by-name/as/asciidoctor/Gemfile           |   7 +
 pkgs/by-name/as/asciidoctor/Gemfile.lock      |  71 ++
 pkgs/by-name/as/asciidoctor/gemset.nix        | 300 ++++++++
 pkgs/by-name/as/asciidoctor/package.nix       |  30 +
 .../asciidoctor-with-extensions/Gemfile       |  14 -
 .../asciidoctor-with-extensions/Gemfile.lock  | 154 ----
 .../asciidoctor-with-extensions/default.nix   |  46 --
 .../asciidoctor-with-extensions/gemset.nix    | 706 ------------------
 pkgs/tools/typesetting/asciidoctor/Gemfile    |   7 -
 .../typesetting/asciidoctor/Gemfile.lock      |  71 --
 .../tools/typesetting/asciidoctor/default.nix |  30 -
 pkgs/tools/typesetting/asciidoctor/gemset.nix | 300 --------
 pkgs/top-level/all-packages.nix               |   4 -
 17 files changed, 1328 insertions(+), 1332 deletions(-)
 create mode 100644 pkgs/by-name/as/asciidoctor-with-extensions/Gemfile
 create mode 100644 pkgs/by-name/as/asciidoctor-with-extensions/Gemfile.lock
 create mode 100644 pkgs/by-name/as/asciidoctor-with-extensions/gemset.nix
 create mode 100644 pkgs/by-name/as/asciidoctor-with-extensions/package.nix
 create mode 100644 pkgs/by-name/as/asciidoctor/Gemfile
 create mode 100644 pkgs/by-name/as/asciidoctor/Gemfile.lock
 create mode 100644 pkgs/by-name/as/asciidoctor/gemset.nix
 create mode 100644 pkgs/by-name/as/asciidoctor/package.nix
 delete mode 100644 pkgs/tools/typesetting/asciidoctor-with-extensions/Gemfile
 delete mode 100644 pkgs/tools/typesetting/asciidoctor-with-extensions/Gemfile.lock
 delete mode 100644 pkgs/tools/typesetting/asciidoctor-with-extensions/default.nix
 delete mode 100644 pkgs/tools/typesetting/asciidoctor-with-extensions/gemset.nix
 delete mode 100644 pkgs/tools/typesetting/asciidoctor/Gemfile
 delete mode 100644 pkgs/tools/typesetting/asciidoctor/Gemfile.lock
 delete mode 100644 pkgs/tools/typesetting/asciidoctor/default.nix
 delete mode 100644 pkgs/tools/typesetting/asciidoctor/gemset.nix

diff --git a/pkgs/by-name/as/asciidoctor-with-extensions/Gemfile b/pkgs/by-name/as/asciidoctor-with-extensions/Gemfile
new file mode 100644
index 000000000000..12c132a81d1c
--- /dev/null
+++ b/pkgs/by-name/as/asciidoctor-with-extensions/Gemfile
@@ -0,0 +1,14 @@
+source 'https://rubygems.org'
+gem 'asciidoctor'
+gem 'asciidoctor-bibtex'
+gem 'asciidoctor-diagram'
+gem 'asciidoctor-epub3'
+gem 'asciidoctor-html5s'
+gem 'asciidoctor-mathematical'
+gem 'asciidoctor-multipage'
+gem 'asciidoctor-pdf'
+gem 'asciidoctor-reducer'
+gem 'asciidoctor-revealjs'
+gem 'coderay'
+gem 'pygments.rb'
+gem 'rouge'
diff --git a/pkgs/by-name/as/asciidoctor-with-extensions/Gemfile.lock b/pkgs/by-name/as/asciidoctor-with-extensions/Gemfile.lock
new file mode 100644
index 000000000000..203407169bda
--- /dev/null
+++ b/pkgs/by-name/as/asciidoctor-with-extensions/Gemfile.lock
@@ -0,0 +1,154 @@
+GEM
+  remote: https://rubygems.org/
+  specs:
+    Ascii85 (1.1.1)
+    addressable (2.8.7)
+      public_suffix (>= 2.0.2, < 7.0)
+    afm (0.2.2)
+    asciidoctor (2.0.23)
+    asciidoctor-bibtex (0.9.0)
+      asciidoctor (~> 2.0)
+      bibtex-ruby (~> 6.1)
+      citeproc-ruby (~> 1)
+      csl-styles (~> 1)
+      latex-decode (~> 0.2)
+    asciidoctor-diagram (2.3.1)
+      asciidoctor (>= 1.5.7, < 3.x)
+      asciidoctor-diagram-ditaamini (~> 1.0)
+      asciidoctor-diagram-plantuml (~> 1.2021)
+      rexml
+    asciidoctor-diagram-batik (1.17)
+    asciidoctor-diagram-ditaamini (1.0.3)
+    asciidoctor-diagram-plantuml (1.2024.6)
+      asciidoctor-diagram-batik (~> 1.17)
+    asciidoctor-epub3 (2.1.3)
+      asciidoctor (~> 2.0)
+      gepub (>= 1.0.0, <= 1.0.15)
+      mime-types (~> 3.0)
+      sass
+    asciidoctor-html5s (0.5.1)
+      asciidoctor (>= 1.5.7, < 3.0)
+      thread_safe (~> 0.3.4)
+    asciidoctor-mathematical (0.3.5)
+      asciidoctor (~> 2.0)
+      asciimath (~> 2.0)
+      mathematical (~> 1.6.0)
+    asciidoctor-multipage (0.0.19)
+      asciidoctor (>= 2.0.11, < 2.1)
+    asciidoctor-pdf (2.3.19)
+      asciidoctor (~> 2.0)
+      concurrent-ruby (~> 1.1)
+      matrix (~> 0.4)
+      prawn (~> 2.4.0)
+      prawn-icon (~> 3.0.0)
+      prawn-svg (~> 0.34.0)
+      prawn-table (~> 0.2.0)
+      prawn-templates (~> 0.1.0)
+      treetop (~> 1.6.0)
+      ttfunk (~> 1.7.0)
+    asciidoctor-reducer (1.0.6)
+      asciidoctor (~> 2.0)
+    asciidoctor-revealjs (5.1.0)
+      asciidoctor (>= 2.0.0, < 3.0.0)
+    asciimath (2.0.5)
+    bibtex-ruby (6.1.0)
+      latex-decode (~> 0.0)
+      racc (~> 1.7)
+    citeproc (1.0.10)
+      namae (~> 1.0)
+    citeproc-ruby (1.1.14)
+      citeproc (~> 1.0, >= 1.0.9)
+      csl (~> 1.6)
+    coderay (1.1.3)
+    concurrent-ruby (1.3.4)
+    csl (1.6.0)
+      namae (~> 1.0)
+      rexml
+    csl-styles (1.0.1.11)
+      csl (~> 1.0)
+    css_parser (1.19.1)
+      addressable
+    ffi (1.17.0)
+    gepub (1.0.15)
+      nokogiri (>= 1.8.2, < 2.0)
+      rubyzip (> 1.1.1, < 2.4)
+    hashery (2.1.2)
+    latex-decode (0.4.0)
+    logger (1.6.1)
+    mathematical (1.6.20)
+      ruby-enum (>= 0.4, < 2.0)
+    matrix (0.4.2)
+    mime-types (3.6.0)
+      logger
+      mime-types-data (~> 3.2015)
+    mime-types-data (3.2024.1001)
+    mini_portile2 (2.8.7)
+    namae (1.2.0)
+      racc (~> 1.7)
+    nokogiri (1.16.7)
+      mini_portile2 (~> 2.8.2)
+      racc (~> 1.4)
+    pdf-core (0.9.0)
+    pdf-reader (2.12.0)
+      Ascii85 (~> 1.0)
+      afm (~> 0.2.1)
+      hashery (~> 2.0)
+      ruby-rc4
+      ttfunk
+    polyglot (0.3.5)
+    prawn (2.4.0)
+      pdf-core (~> 0.9.0)
+      ttfunk (~> 1.7)
+    prawn-icon (3.0.0)
+      prawn (>= 1.1.0, < 3.0.0)
+    prawn-svg (0.34.2)
+      css_parser (~> 1.6)
+      matrix (~> 0.4.2)
+      prawn (>= 0.11.1, < 3)
+      rexml (~> 3.2)
+    prawn-table (0.2.2)
+      prawn (>= 1.3.0, < 3.0.0)
+    prawn-templates (0.1.2)
+      pdf-reader (~> 2.0)
+      prawn (~> 2.2)
+    public_suffix (6.0.1)
+    pygments.rb (3.0.0)
+    racc (1.8.1)
+    rb-fsevent (0.11.2)
+    rb-inotify (0.11.1)
+      ffi (~> 1.0)
+    rexml (3.3.9)
+    rouge (4.4.0)
+    ruby-enum (1.0.0)
+    ruby-rc4 (0.1.5)
+    rubyzip (2.3.2)
+    sass (3.7.4)
+      sass-listen (~> 4.0.0)
+    sass-listen (4.0.0)
+      rb-fsevent (~> 0.9, >= 0.9.4)
+      rb-inotify (~> 0.9, >= 0.9.7)
+    thread_safe (0.3.6)
+    treetop (1.6.12)
+      polyglot (~> 0.3)
+    ttfunk (1.7.0)
+
+PLATFORMS
+  ruby
+
+DEPENDENCIES
+  asciidoctor
+  asciidoctor-bibtex
+  asciidoctor-diagram
+  asciidoctor-epub3
+  asciidoctor-html5s
+  asciidoctor-mathematical
+  asciidoctor-multipage
+  asciidoctor-pdf
+  asciidoctor-reducer
+  asciidoctor-revealjs
+  coderay
+  pygments.rb
+  rouge
+
+BUNDLED WITH
+   2.5.16
diff --git a/pkgs/by-name/as/asciidoctor-with-extensions/gemset.nix b/pkgs/by-name/as/asciidoctor-with-extensions/gemset.nix
new file mode 100644
index 000000000000..f03701683895
--- /dev/null
+++ b/pkgs/by-name/as/asciidoctor-with-extensions/gemset.nix
@@ -0,0 +1,706 @@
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
+  afm = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "06kj9hgd0z8pj27bxp2diwqh6fv7qhwwm17z64rhdc4sfn76jgn8";
+      type = "gem";
+    };
+    version = "0.2.2";
+  };
+  Ascii85 = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1c62cx96r0v265mywnlik43qx0wf6bjbzl54qa47x6dzjg861mvk";
+      type = "gem";
+    };
+    version = "1.1.1";
+  };
+  asciidoctor = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1wyxgwmnz9bw377r3lba26b090hbsq9qnbw8575a1prpy83qh82j";
+      type = "gem";
+    };
+    version = "2.0.23";
+  };
+  asciidoctor-bibtex = {
+    dependencies = [
+      "asciidoctor"
+      "bibtex-ruby"
+      "citeproc-ruby"
+      "csl-styles"
+      "latex-decode"
+    ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "16l7s926h6cjzy4y582sf3x32l4w10klmdnphxi7p4g6d8vhb61y";
+      type = "gem";
+    };
+    version = "0.9.0";
+  };
+  asciidoctor-diagram = {
+    dependencies = [
+      "asciidoctor"
+      "asciidoctor-diagram-ditaamini"
+      "asciidoctor-diagram-plantuml"
+      "rexml"
+    ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1214scxm36k409gfy3wilfqx3akrm52r530zmra6cmmf6d22c5q4";
+      type = "gem";
+    };
+    version = "2.3.1";
+  };
+  asciidoctor-diagram-batik = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0220xqxmkmimxmhsqhlbr0hslijvnhzdds3s6h6fxbxqrrmm0jrl";
+      type = "gem";
+    };
+    version = "1.17";
+  };
+  asciidoctor-diagram-ditaamini = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "13h65bfbq7hc7z3kqn0m28w9c6ap7fikpjcvsdga6jg01slb4c56";
+      type = "gem";
+    };
+    version = "1.0.3";
+  };
+  asciidoctor-diagram-plantuml = {
+    dependencies = [ "asciidoctor-diagram-batik" ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "173mp5vnzvn3yv9fw0p66rsbxaip9lhphw22yn19l62d1drlmhia";
+      type = "gem";
+    };
+    version = "1.2024.6";
+  };
+  asciidoctor-epub3 = {
+    dependencies = [
+      "asciidoctor"
+      "gepub"
+      "mime-types"
+      "sass"
+    ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1yn2nhr7fr5rx7fn0nhw44gf7iampiy53bw59agpfl7h2dyazjll";
+      type = "gem";
+    };
+    version = "2.1.3";
+  };
+  asciidoctor-html5s = {
+    dependencies = [
+      "asciidoctor"
+      "thread_safe"
+    ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1zfbfcqyrsk8bnd526ang3b4j3m5pbns7x3fdxarrm8vv1qplss1";
+      type = "gem";
+    };
+    version = "0.5.1";
+  };
+  asciidoctor-mathematical = {
+    dependencies = [
+      "asciidoctor"
+      "asciimath"
+      "mathematical"
+    ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1lxfq7qn3ql642pva6jh3h1abm9j9daxg5icfn1h73k6cjsmcisp";
+      type = "gem";
+    };
+    version = "0.3.5";
+  };
+  asciidoctor-multipage = {
+    dependencies = [ "asciidoctor" ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1hjqqiibqrmx0147m8b372s57rmhixmpxgv4kwdpnkqbkqgykh7i";
+      type = "gem";
+    };
+    version = "0.0.19";
+  };
+  asciidoctor-pdf = {
+    dependencies = [
+      "asciidoctor"
+      "concurrent-ruby"
+      "matrix"
+      "prawn"
+      "prawn-icon"
+      "prawn-svg"
+      "prawn-table"
+      "prawn-templates"
+      "treetop"
+      "ttfunk"
+    ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1ybkw3xjv75xsc0wbwg76bk83sfspr50k2phshpvh9ynchli8jh3";
+      type = "gem";
+    };
+    version = "2.3.19";
+  };
+  asciidoctor-reducer = {
+    dependencies = [ "asciidoctor" ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1fbrk97mdn26zk118dav2ckyiw6kgrlbkkhdcasawsl42hj16slw";
+      type = "gem";
+    };
+    version = "1.0.6";
+  };
+  asciidoctor-revealjs = {
+    dependencies = [ "asciidoctor" ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0jgazcfzn577xlichfj0rvci0fayp63xcng11ss9mmwqgk48ri53";
+      type = "gem";
+    };
+    version = "5.1.0";
+  };
+  asciimath = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1ny2qql3lgh7gx54psji2lm4mmbwyiwy00a17w26rjyh6cy55491";
+      type = "gem";
+    };
+    version = "2.0.5";
+  };
+  bibtex-ruby = {
+    dependencies = [
+      "latex-decode"
+      "racc"
+    ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1ggx2j1gi46f1a6p45l1abk3nryfg1pj0cdlyrnilnqqpr1cfc96";
+      type = "gem";
+    };
+    version = "6.1.0";
+  };
+  citeproc = {
+    dependencies = [ "namae" ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "13vl5sjmksk5a8kjcqnjxh7kn9gn1n4f9p1rvqfgsfhs54p0m6l2";
+      type = "gem";
+    };
+    version = "1.0.10";
+  };
+  citeproc-ruby = {
+    dependencies = [
+      "citeproc"
+      "csl"
+    ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0a8ahyhhmdinl4kcyv51r74ipnclmfyz4zjv366dns8v49n5vkk3";
+      type = "gem";
+    };
+    version = "1.1.14";
+  };
+  coderay = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0jvxqxzply1lwp7ysn94zjhh57vc14mcshw1ygw14ib8lhc00lyw";
+      type = "gem";
+    };
+    version = "1.1.3";
+  };
+  concurrent-ruby = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0chwfdq2a6kbj6xz9l6zrdfnyghnh32si82la1dnpa5h75ir5anl";
+      type = "gem";
+    };
+    version = "1.3.4";
+  };
+  csl = {
+    dependencies = [
+      "namae"
+      "rexml"
+    ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0n8iqmzvvqy2b1wfr4c7yj28x4z3zgm36628y8ybl49dgnmjycrk";
+      type = "gem";
+    };
+    version = "1.6.0";
+  };
+  csl-styles = {
+    dependencies = [ "csl" ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0l29qlk7i74088fpba5iqhhgiqkj7glcmc42nbmvgqysx577nag8";
+      type = "gem";
+    };
+    version = "1.0.1.11";
+  };
+  css_parser = {
+    dependencies = [ "addressable" ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "17i0fn99kswvfps8r698zw2cr16rc98xdrl0d26y36rv3vhdqh0r";
+      type = "gem";
+    };
+    version = "1.19.1";
+  };
+  ffi = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "07139870npj59jnl8vmk39ja3gdk3fb5z9vc0lf32y2h891hwqsi";
+      type = "gem";
+    };
+    version = "1.17.0";
+  };
+  gepub = {
+    dependencies = [
+      "nokogiri"
+      "rubyzip"
+    ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "08fny807zd4700f263ckc76bladjipsniyk3clv8a7x76x3fqshx";
+      type = "gem";
+    };
+    version = "1.0.15";
+  };
+  hashery = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0qj8815bf7q6q7llm5rzdz279gzmpqmqqicxnzv066a020iwqffj";
+      type = "gem";
+    };
+    version = "2.1.2";
+  };
+  latex-decode = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1y5xn3zwghpqr6lvs4s0mn5knms8zw3zk7jb58zkkiagb386nq72";
+      type = "gem";
+    };
+    version = "0.4.0";
+  };
+  logger = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0lwncq2rf8gm79g2rcnnyzs26ma1f4wnfjm6gs4zf2wlsdz5in9s";
+      type = "gem";
+    };
+    version = "1.6.1";
+  };
+  mathematical = {
+    dependencies = [ "ruby-enum" ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0y103dvfjswm5r0xafyjrw6ybvz1qrqfa4lvpk9gdhbzwpaiwy4r";
+      type = "gem";
+    };
+    version = "1.6.20";
+  };
+  matrix = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1h2cgkpzkh3dd0flnnwfq6f3nl2b1zff9lvqz8xs853ssv5kq23i";
+      type = "gem";
+    };
+    version = "0.4.2";
+  };
+  mime-types = {
+    dependencies = [
+      "logger"
+      "mime-types-data"
+    ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0r34mc3n7sxsbm9mzyzy8m3dvq7pwbryyc8m452axkj0g2axnwbg";
+      type = "gem";
+    };
+    version = "3.6.0";
+  };
+  mime-types-data = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "06dbn0j13jwdrmlvrjd50mxqrjlkh3lvxp0afh4glyzbliqvqpsd";
+      type = "gem";
+    };
+    version = "3.2024.1001";
+  };
+  mini_portile2 = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1q1f2sdw3y3y9mnym9dhjgsjr72sq975cfg5c4yx7gwv8nmzbvhk";
+      type = "gem";
+    };
+    version = "2.8.7";
+  };
+  namae = {
+    dependencies = [ "racc" ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "17fmp6p74ai2w984xayv3kz2nh44w81hqqvn4cfrim3g115wwh9m";
+      type = "gem";
+    };
+    version = "1.2.0";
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
+      sha256 = "15gysw8rassqgdq3kwgl4mhqmrgh7nk2qvrcqp4ijyqazgywn6gq";
+      type = "gem";
+    };
+    version = "1.16.7";
+  };
+  pdf-core = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1fz0yj4zrlii2j08kaw11j769s373ayz8jrdhxwwjzmm28pqndjg";
+      type = "gem";
+    };
+    version = "0.9.0";
+  };
+  pdf-reader = {
+    dependencies = [
+      "Ascii85"
+      "afm"
+      "hashery"
+      "ruby-rc4"
+      "ttfunk"
+    ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0n0pp7blk3np3fqsb54l34fsamrww80cp3dhlhskfayg7542mrv1";
+      type = "gem";
+    };
+    version = "2.12.0";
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
+  prawn = {
+    dependencies = [
+      "pdf-core"
+      "ttfunk"
+    ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1g9avv2rprsjisdk137s9ljr05r7ajhm78hxa1vjsv0jyx22f1l2";
+      type = "gem";
+    };
+    version = "2.4.0";
+  };
+  prawn-icon = {
+    dependencies = [ "prawn" ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1xdnjik5zinnkjavmybbh2s52wzcpb8hzaqckiv0mxp0vs0x9j6s";
+      type = "gem";
+    };
+    version = "3.0.0";
+  };
+  prawn-svg = {
+    dependencies = [
+      "css_parser"
+      "matrix"
+      "prawn"
+      "rexml"
+    ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "143sfwadbdrgi57am8ikalryjijdyl82h2sdc1cns3wl6b9pkzxg";
+      type = "gem";
+    };
+    version = "0.34.2";
+  };
+  prawn-table = {
+    dependencies = [ "prawn" ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1nxd6qmxqwl850icp18wjh5k0s3amxcajdrkjyzpfgq0kvilcv9k";
+      type = "gem";
+    };
+    version = "0.2.2";
+  };
+  prawn-templates = {
+    dependencies = [
+      "pdf-reader"
+      "prawn"
+    ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1w9irn3rllm992c6j7fsx81gg539i7yy8zfddyw7q53hnlys0yhi";
+      type = "gem";
+    };
+    version = "0.1.2";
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
+  "pygments.rb" = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "14xhvfnj188pypy6pxj29hrn60pznv6dc4ycdgyd6jv2d769wwj1";
+      type = "gem";
+    };
+    version = "3.0.0";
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
+  rb-fsevent = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1zmf31rnpm8553lqwibvv3kkx0v7majm1f341xbxc0bk5sbhp423";
+      type = "gem";
+    };
+    version = "0.11.2";
+  };
+  rb-inotify = {
+    dependencies = [ "ffi" ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0vmy8xgahixcz6hzwy4zdcyn2y6d6ri8dqv5xccgzc1r292019x0";
+      type = "gem";
+    };
+    version = "0.11.1";
+  };
+  rexml = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1j9p66pmfgxnzp76ksssyfyqqrg7281dyi3xyknl3wwraaw7a66p";
+      type = "gem";
+    };
+    version = "3.3.9";
+  };
+  rouge = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0r0b48945hakgy0y7lg6h1bb7pkfz8jqd0r6777f80ij3sansvbs";
+      type = "gem";
+    };
+    version = "4.4.0";
+  };
+  ruby-enum = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1ry6ha94a5jqbj5y3x9k0szyy3jgnsfyxvva98nivg6yx1dfyrz7";
+      type = "gem";
+    };
+    version = "1.0.0";
+  };
+  ruby-rc4 = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "00vci475258mmbvsdqkmqadlwn6gj9m01sp7b5a3zd90knil1k00";
+      type = "gem";
+    };
+    version = "0.1.5";
+  };
+  rubyzip = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0grps9197qyxakbpw02pda59v45lfgbgiyw48i0mq9f2bn9y6mrz";
+      type = "gem";
+    };
+    version = "2.3.2";
+  };
+  sass = {
+    dependencies = [ "sass-listen" ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0p95lhs0jza5l7hqci1isflxakz83xkj97lkvxl919is0lwhv2w0";
+      type = "gem";
+    };
+    version = "3.7.4";
+  };
+  sass-listen = {
+    dependencies = [
+      "rb-fsevent"
+      "rb-inotify"
+    ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0xw3q46cmahkgyldid5hwyiwacp590zj2vmswlll68ryvmvcp7df";
+      type = "gem";
+    };
+    version = "4.0.0";
+  };
+  thread_safe = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0nmhcgq6cgz44srylra07bmaw99f5271l0dpsvl5f75m44l0gmwy";
+      type = "gem";
+    };
+    version = "0.3.6";
+  };
+  treetop = {
+    dependencies = [ "polyglot" ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0adc8qblz8ii668r3rksjx83p675iryh52rvdvysimx2hkbasj7d";
+      type = "gem";
+    };
+    version = "1.6.12";
+  };
+  ttfunk = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "15iaxz9iak5643bq2bc0jkbjv8w2zn649lxgvh5wg48q9d4blw13";
+      type = "gem";
+    };
+    version = "1.7.0";
+  };
+}
diff --git a/pkgs/by-name/as/asciidoctor-with-extensions/package.nix b/pkgs/by-name/as/asciidoctor-with-extensions/package.nix
new file mode 100644
index 000000000000..1c21d8238659
--- /dev/null
+++ b/pkgs/by-name/as/asciidoctor-with-extensions/package.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  bundlerApp,
+  bundlerUpdateScript,
+  makeWrapper,
+  withJava ? true,
+  jre, # Used by asciidoctor-diagram for ditaa and PlantUML
+}:
+
+let
+  path = lib.makeBinPath (lib.optional withJava jre);
+in
+bundlerApp rec {
+  pname = "asciidoctor";
+  gemdir = ./.;
+
+  exes = [
+    "asciidoctor"
+    "asciidoctor-epub3"
+    "asciidoctor-multipage"
+    "asciidoctor-pdf"
+    "asciidoctor-reducer"
+    "asciidoctor-revealjs"
+  ];
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  postBuild = lib.optionalString (path != "") (
+    lib.concatMapStrings (exe: ''
+      wrapProgram $out/bin/${exe} \
+        --prefix PATH : ${path}
+    '') exes
+  );
+
+  passthru = {
+    updateScript = bundlerUpdateScript "asciidoctor-with-extensions";
+  };
+
+  meta = with lib; {
+    description = "Faster Asciidoc processor written in Ruby, with many extensions enabled";
+    homepage = "https://asciidoctor.org/";
+    license = licenses.mit;
+    maintainers = with maintainers; [ doronbehar ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/by-name/as/asciidoctor/Gemfile b/pkgs/by-name/as/asciidoctor/Gemfile
new file mode 100644
index 000000000000..a485cb2e12c3
--- /dev/null
+++ b/pkgs/by-name/as/asciidoctor/Gemfile
@@ -0,0 +1,7 @@
+source 'https://rubygems.org'
+gem 'asciidoctor'
+gem 'asciidoctor-pdf'
+gem 'coderay'
+gem 'pygments.rb'
+gem 'rouge'
+gem 'tilt'
diff --git a/pkgs/by-name/as/asciidoctor/Gemfile.lock b/pkgs/by-name/as/asciidoctor/Gemfile.lock
new file mode 100644
index 000000000000..0a8b2fae43fd
--- /dev/null
+++ b/pkgs/by-name/as/asciidoctor/Gemfile.lock
@@ -0,0 +1,71 @@
+GEM
+  remote: https://rubygems.org/
+  specs:
+    Ascii85 (1.1.1)
+    addressable (2.8.7)
+      public_suffix (>= 2.0.2, < 7.0)
+    afm (0.2.2)
+    asciidoctor (2.0.23)
+    asciidoctor-pdf (2.3.19)
+      asciidoctor (~> 2.0)
+      concurrent-ruby (~> 1.1)
+      matrix (~> 0.4)
+      prawn (~> 2.4.0)
+      prawn-icon (~> 3.0.0)
+      prawn-svg (~> 0.34.0)
+      prawn-table (~> 0.2.0)
+      prawn-templates (~> 0.1.0)
+      treetop (~> 1.6.0)
+      ttfunk (~> 1.7.0)
+    coderay (1.1.3)
+    concurrent-ruby (1.3.4)
+    css_parser (1.19.1)
+      addressable
+    hashery (2.1.2)
+    matrix (0.4.2)
+    pdf-core (0.9.0)
+    pdf-reader (2.12.0)
+      Ascii85 (~> 1.0)
+      afm (~> 0.2.1)
+      hashery (~> 2.0)
+      ruby-rc4
+      ttfunk
+    polyglot (0.3.5)
+    prawn (2.4.0)
+      pdf-core (~> 0.9.0)
+      ttfunk (~> 1.7)
+    prawn-icon (3.0.0)
+      prawn (>= 1.1.0, < 3.0.0)
+    prawn-svg (0.34.2)
+      css_parser (~> 1.6)
+      matrix (~> 0.4.2)
+      prawn (>= 0.11.1, < 3)
+      rexml (~> 3.2)
+    prawn-table (0.2.2)
+      prawn (>= 1.3.0, < 3.0.0)
+    prawn-templates (0.1.2)
+      pdf-reader (~> 2.0)
+      prawn (~> 2.2)
+    public_suffix (6.0.1)
+    pygments.rb (3.0.0)
+    rexml (3.3.9)
+    rouge (4.4.0)
+    ruby-rc4 (0.1.5)
+    tilt (2.4.0)
+    treetop (1.6.12)
+      polyglot (~> 0.3)
+    ttfunk (1.7.0)
+
+PLATFORMS
+  ruby
+
+DEPENDENCIES
+  asciidoctor
+  asciidoctor-pdf
+  coderay
+  pygments.rb
+  rouge
+  tilt
+
+BUNDLED WITH
+   2.5.16
diff --git a/pkgs/by-name/as/asciidoctor/gemset.nix b/pkgs/by-name/as/asciidoctor/gemset.nix
new file mode 100644
index 000000000000..675e85555138
--- /dev/null
+++ b/pkgs/by-name/as/asciidoctor/gemset.nix
@@ -0,0 +1,300 @@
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
+  afm = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "06kj9hgd0z8pj27bxp2diwqh6fv7qhwwm17z64rhdc4sfn76jgn8";
+      type = "gem";
+    };
+    version = "0.2.2";
+  };
+  Ascii85 = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1c62cx96r0v265mywnlik43qx0wf6bjbzl54qa47x6dzjg861mvk";
+      type = "gem";
+    };
+    version = "1.1.1";
+  };
+  asciidoctor = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1wyxgwmnz9bw377r3lba26b090hbsq9qnbw8575a1prpy83qh82j";
+      type = "gem";
+    };
+    version = "2.0.23";
+  };
+  asciidoctor-pdf = {
+    dependencies = [
+      "asciidoctor"
+      "concurrent-ruby"
+      "matrix"
+      "prawn"
+      "prawn-icon"
+      "prawn-svg"
+      "prawn-table"
+      "prawn-templates"
+      "treetop"
+      "ttfunk"
+    ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1ybkw3xjv75xsc0wbwg76bk83sfspr50k2phshpvh9ynchli8jh3";
+      type = "gem";
+    };
+    version = "2.3.19";
+  };
+  coderay = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0jvxqxzply1lwp7ysn94zjhh57vc14mcshw1ygw14ib8lhc00lyw";
+      type = "gem";
+    };
+    version = "1.1.3";
+  };
+  concurrent-ruby = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0chwfdq2a6kbj6xz9l6zrdfnyghnh32si82la1dnpa5h75ir5anl";
+      type = "gem";
+    };
+    version = "1.3.4";
+  };
+  css_parser = {
+    dependencies = [ "addressable" ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "17i0fn99kswvfps8r698zw2cr16rc98xdrl0d26y36rv3vhdqh0r";
+      type = "gem";
+    };
+    version = "1.19.1";
+  };
+  hashery = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0qj8815bf7q6q7llm5rzdz279gzmpqmqqicxnzv066a020iwqffj";
+      type = "gem";
+    };
+    version = "2.1.2";
+  };
+  matrix = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1h2cgkpzkh3dd0flnnwfq6f3nl2b1zff9lvqz8xs853ssv5kq23i";
+      type = "gem";
+    };
+    version = "0.4.2";
+  };
+  pdf-core = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1fz0yj4zrlii2j08kaw11j769s373ayz8jrdhxwwjzmm28pqndjg";
+      type = "gem";
+    };
+    version = "0.9.0";
+  };
+  pdf-reader = {
+    dependencies = [
+      "Ascii85"
+      "afm"
+      "hashery"
+      "ruby-rc4"
+      "ttfunk"
+    ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0n0pp7blk3np3fqsb54l34fsamrww80cp3dhlhskfayg7542mrv1";
+      type = "gem";
+    };
+    version = "2.12.0";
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
+  prawn = {
+    dependencies = [
+      "pdf-core"
+      "ttfunk"
+    ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1g9avv2rprsjisdk137s9ljr05r7ajhm78hxa1vjsv0jyx22f1l2";
+      type = "gem";
+    };
+    version = "2.4.0";
+  };
+  prawn-icon = {
+    dependencies = [ "prawn" ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1xdnjik5zinnkjavmybbh2s52wzcpb8hzaqckiv0mxp0vs0x9j6s";
+      type = "gem";
+    };
+    version = "3.0.0";
+  };
+  prawn-svg = {
+    dependencies = [
+      "css_parser"
+      "matrix"
+      "prawn"
+      "rexml"
+    ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "143sfwadbdrgi57am8ikalryjijdyl82h2sdc1cns3wl6b9pkzxg";
+      type = "gem";
+    };
+    version = "0.34.2";
+  };
+  prawn-table = {
+    dependencies = [ "prawn" ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1nxd6qmxqwl850icp18wjh5k0s3amxcajdrkjyzpfgq0kvilcv9k";
+      type = "gem";
+    };
+    version = "0.2.2";
+  };
+  prawn-templates = {
+    dependencies = [
+      "pdf-reader"
+      "prawn"
+    ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1w9irn3rllm992c6j7fsx81gg539i7yy8zfddyw7q53hnlys0yhi";
+      type = "gem";
+    };
+    version = "0.1.2";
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
+  "pygments.rb" = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "14xhvfnj188pypy6pxj29hrn60pznv6dc4ycdgyd6jv2d769wwj1";
+      type = "gem";
+    };
+    version = "3.0.0";
+  };
+  rexml = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1j9p66pmfgxnzp76ksssyfyqqrg7281dyi3xyknl3wwraaw7a66p";
+      type = "gem";
+    };
+    version = "3.3.9";
+  };
+  rouge = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0r0b48945hakgy0y7lg6h1bb7pkfz8jqd0r6777f80ij3sansvbs";
+      type = "gem";
+    };
+    version = "4.4.0";
+  };
+  ruby-rc4 = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "00vci475258mmbvsdqkmqadlwn6gj9m01sp7b5a3zd90knil1k00";
+      type = "gem";
+    };
+    version = "0.1.5";
+  };
+  tilt = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0kds7wkxmb038cwp6ravnwn8k65ixc68wpm8j5jx5bhx8ndg4x6z";
+      type = "gem";
+    };
+    version = "2.4.0";
+  };
+  treetop = {
+    dependencies = [ "polyglot" ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0adc8qblz8ii668r3rksjx83p675iryh52rvdvysimx2hkbasj7d";
+      type = "gem";
+    };
+    version = "1.6.12";
+  };
+  ttfunk = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "15iaxz9iak5643bq2bc0jkbjv8w2zn649lxgvh5wg48q9d4blw13";
+      type = "gem";
+    };
+    version = "1.7.0";
+  };
+}
diff --git a/pkgs/by-name/as/asciidoctor/package.nix b/pkgs/by-name/as/asciidoctor/package.nix
new file mode 100644
index 000000000000..43218736abc1
--- /dev/null
+++ b/pkgs/by-name/as/asciidoctor/package.nix
@@ -0,0 +1,30 @@
+{
+  lib,
+  bundlerApp,
+  bundlerUpdateScript,
+}:
+
+bundlerApp {
+  pname = "asciidoctor";
+  gemdir = ./.;
+
+  exes = [
+    "asciidoctor"
+    "asciidoctor-pdf"
+  ];
+
+  passthru = {
+    updateScript = bundlerUpdateScript "asciidoctor";
+  };
+
+  meta = with lib; {
+    description = "Faster Asciidoc processor written in Ruby";
+    homepage = "https://asciidoctor.org/";
+    license = licenses.mit;
+    maintainers = with maintainers; [
+      gpyh
+      nicknovitski
+    ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/tools/typesetting/asciidoctor-with-extensions/Gemfile b/pkgs/tools/typesetting/asciidoctor-with-extensions/Gemfile
deleted file mode 100644
index 12c132a81d1c..000000000000
--- a/pkgs/tools/typesetting/asciidoctor-with-extensions/Gemfile
+++ /dev/null
@@ -1,14 +0,0 @@
-source 'https://rubygems.org'
-gem 'asciidoctor'
-gem 'asciidoctor-bibtex'
-gem 'asciidoctor-diagram'
-gem 'asciidoctor-epub3'
-gem 'asciidoctor-html5s'
-gem 'asciidoctor-mathematical'
-gem 'asciidoctor-multipage'
-gem 'asciidoctor-pdf'
-gem 'asciidoctor-reducer'
-gem 'asciidoctor-revealjs'
-gem 'coderay'
-gem 'pygments.rb'
-gem 'rouge'
diff --git a/pkgs/tools/typesetting/asciidoctor-with-extensions/Gemfile.lock b/pkgs/tools/typesetting/asciidoctor-with-extensions/Gemfile.lock
deleted file mode 100644
index 203407169bda..000000000000
--- a/pkgs/tools/typesetting/asciidoctor-with-extensions/Gemfile.lock
+++ /dev/null
@@ -1,154 +0,0 @@
-GEM
-  remote: https://rubygems.org/
-  specs:
-    Ascii85 (1.1.1)
-    addressable (2.8.7)
-      public_suffix (>= 2.0.2, < 7.0)
-    afm (0.2.2)
-    asciidoctor (2.0.23)
-    asciidoctor-bibtex (0.9.0)
-      asciidoctor (~> 2.0)
-      bibtex-ruby (~> 6.1)
-      citeproc-ruby (~> 1)
-      csl-styles (~> 1)
-      latex-decode (~> 0.2)
-    asciidoctor-diagram (2.3.1)
-      asciidoctor (>= 1.5.7, < 3.x)
-      asciidoctor-diagram-ditaamini (~> 1.0)
-      asciidoctor-diagram-plantuml (~> 1.2021)
-      rexml
-    asciidoctor-diagram-batik (1.17)
-    asciidoctor-diagram-ditaamini (1.0.3)
-    asciidoctor-diagram-plantuml (1.2024.6)
-      asciidoctor-diagram-batik (~> 1.17)
-    asciidoctor-epub3 (2.1.3)
-      asciidoctor (~> 2.0)
-      gepub (>= 1.0.0, <= 1.0.15)
-      mime-types (~> 3.0)
-      sass
-    asciidoctor-html5s (0.5.1)
-      asciidoctor (>= 1.5.7, < 3.0)
-      thread_safe (~> 0.3.4)
-    asciidoctor-mathematical (0.3.5)
-      asciidoctor (~> 2.0)
-      asciimath (~> 2.0)
-      mathematical (~> 1.6.0)
-    asciidoctor-multipage (0.0.19)
-      asciidoctor (>= 2.0.11, < 2.1)
-    asciidoctor-pdf (2.3.19)
-      asciidoctor (~> 2.0)
-      concurrent-ruby (~> 1.1)
-      matrix (~> 0.4)
-      prawn (~> 2.4.0)
-      prawn-icon (~> 3.0.0)
-      prawn-svg (~> 0.34.0)
-      prawn-table (~> 0.2.0)
-      prawn-templates (~> 0.1.0)
-      treetop (~> 1.6.0)
-      ttfunk (~> 1.7.0)
-    asciidoctor-reducer (1.0.6)
-      asciidoctor (~> 2.0)
-    asciidoctor-revealjs (5.1.0)
-      asciidoctor (>= 2.0.0, < 3.0.0)
-    asciimath (2.0.5)
-    bibtex-ruby (6.1.0)
-      latex-decode (~> 0.0)
-      racc (~> 1.7)
-    citeproc (1.0.10)
-      namae (~> 1.0)
-    citeproc-ruby (1.1.14)
-      citeproc (~> 1.0, >= 1.0.9)
-      csl (~> 1.6)
-    coderay (1.1.3)
-    concurrent-ruby (1.3.4)
-    csl (1.6.0)
-      namae (~> 1.0)
-      rexml
-    csl-styles (1.0.1.11)
-      csl (~> 1.0)
-    css_parser (1.19.1)
-      addressable
-    ffi (1.17.0)
-    gepub (1.0.15)
-      nokogiri (>= 1.8.2, < 2.0)
-      rubyzip (> 1.1.1, < 2.4)
-    hashery (2.1.2)
-    latex-decode (0.4.0)
-    logger (1.6.1)
-    mathematical (1.6.20)
-      ruby-enum (>= 0.4, < 2.0)
-    matrix (0.4.2)
-    mime-types (3.6.0)
-      logger
-      mime-types-data (~> 3.2015)
-    mime-types-data (3.2024.1001)
-    mini_portile2 (2.8.7)
-    namae (1.2.0)
-      racc (~> 1.7)
-    nokogiri (1.16.7)
-      mini_portile2 (~> 2.8.2)
-      racc (~> 1.4)
-    pdf-core (0.9.0)
-    pdf-reader (2.12.0)
-      Ascii85 (~> 1.0)
-      afm (~> 0.2.1)
-      hashery (~> 2.0)
-      ruby-rc4
-      ttfunk
-    polyglot (0.3.5)
-    prawn (2.4.0)
-      pdf-core (~> 0.9.0)
-      ttfunk (~> 1.7)
-    prawn-icon (3.0.0)
-      prawn (>= 1.1.0, < 3.0.0)
-    prawn-svg (0.34.2)
-      css_parser (~> 1.6)
-      matrix (~> 0.4.2)
-      prawn (>= 0.11.1, < 3)
-      rexml (~> 3.2)
-    prawn-table (0.2.2)
-      prawn (>= 1.3.0, < 3.0.0)
-    prawn-templates (0.1.2)
-      pdf-reader (~> 2.0)
-      prawn (~> 2.2)
-    public_suffix (6.0.1)
-    pygments.rb (3.0.0)
-    racc (1.8.1)
-    rb-fsevent (0.11.2)
-    rb-inotify (0.11.1)
-      ffi (~> 1.0)
-    rexml (3.3.9)
-    rouge (4.4.0)
-    ruby-enum (1.0.0)
-    ruby-rc4 (0.1.5)
-    rubyzip (2.3.2)
-    sass (3.7.4)
-      sass-listen (~> 4.0.0)
-    sass-listen (4.0.0)
-      rb-fsevent (~> 0.9, >= 0.9.4)
-      rb-inotify (~> 0.9, >= 0.9.7)
-    thread_safe (0.3.6)
-    treetop (1.6.12)
-      polyglot (~> 0.3)
-    ttfunk (1.7.0)
-
-PLATFORMS
-  ruby
-
-DEPENDENCIES
-  asciidoctor
-  asciidoctor-bibtex
-  asciidoctor-diagram
-  asciidoctor-epub3
-  asciidoctor-html5s
-  asciidoctor-mathematical
-  asciidoctor-multipage
-  asciidoctor-pdf
-  asciidoctor-reducer
-  asciidoctor-revealjs
-  coderay
-  pygments.rb
-  rouge
-
-BUNDLED WITH
-   2.5.16
diff --git a/pkgs/tools/typesetting/asciidoctor-with-extensions/default.nix b/pkgs/tools/typesetting/asciidoctor-with-extensions/default.nix
deleted file mode 100644
index 1c21d8238659..000000000000
--- a/pkgs/tools/typesetting/asciidoctor-with-extensions/default.nix
+++ /dev/null
@@ -1,46 +0,0 @@
-{
-  lib,
-  bundlerApp,
-  bundlerUpdateScript,
-  makeWrapper,
-  withJava ? true,
-  jre, # Used by asciidoctor-diagram for ditaa and PlantUML
-}:
-
-let
-  path = lib.makeBinPath (lib.optional withJava jre);
-in
-bundlerApp rec {
-  pname = "asciidoctor";
-  gemdir = ./.;
-
-  exes = [
-    "asciidoctor"
-    "asciidoctor-epub3"
-    "asciidoctor-multipage"
-    "asciidoctor-pdf"
-    "asciidoctor-reducer"
-    "asciidoctor-revealjs"
-  ];
-
-  nativeBuildInputs = [ makeWrapper ];
-
-  postBuild = lib.optionalString (path != "") (
-    lib.concatMapStrings (exe: ''
-      wrapProgram $out/bin/${exe} \
-        --prefix PATH : ${path}
-    '') exes
-  );
-
-  passthru = {
-    updateScript = bundlerUpdateScript "asciidoctor-with-extensions";
-  };
-
-  meta = with lib; {
-    description = "Faster Asciidoc processor written in Ruby, with many extensions enabled";
-    homepage = "https://asciidoctor.org/";
-    license = licenses.mit;
-    maintainers = with maintainers; [ doronbehar ];
-    platforms = platforms.unix;
-  };
-}
diff --git a/pkgs/tools/typesetting/asciidoctor-with-extensions/gemset.nix b/pkgs/tools/typesetting/asciidoctor-with-extensions/gemset.nix
deleted file mode 100644
index f03701683895..000000000000
--- a/pkgs/tools/typesetting/asciidoctor-with-extensions/gemset.nix
+++ /dev/null
@@ -1,706 +0,0 @@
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
-  afm = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "06kj9hgd0z8pj27bxp2diwqh6fv7qhwwm17z64rhdc4sfn76jgn8";
-      type = "gem";
-    };
-    version = "0.2.2";
-  };
-  Ascii85 = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "1c62cx96r0v265mywnlik43qx0wf6bjbzl54qa47x6dzjg861mvk";
-      type = "gem";
-    };
-    version = "1.1.1";
-  };
-  asciidoctor = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "1wyxgwmnz9bw377r3lba26b090hbsq9qnbw8575a1prpy83qh82j";
-      type = "gem";
-    };
-    version = "2.0.23";
-  };
-  asciidoctor-bibtex = {
-    dependencies = [
-      "asciidoctor"
-      "bibtex-ruby"
-      "citeproc-ruby"
-      "csl-styles"
-      "latex-decode"
-    ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "16l7s926h6cjzy4y582sf3x32l4w10klmdnphxi7p4g6d8vhb61y";
-      type = "gem";
-    };
-    version = "0.9.0";
-  };
-  asciidoctor-diagram = {
-    dependencies = [
-      "asciidoctor"
-      "asciidoctor-diagram-ditaamini"
-      "asciidoctor-diagram-plantuml"
-      "rexml"
-    ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "1214scxm36k409gfy3wilfqx3akrm52r530zmra6cmmf6d22c5q4";
-      type = "gem";
-    };
-    version = "2.3.1";
-  };
-  asciidoctor-diagram-batik = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0220xqxmkmimxmhsqhlbr0hslijvnhzdds3s6h6fxbxqrrmm0jrl";
-      type = "gem";
-    };
-    version = "1.17";
-  };
-  asciidoctor-diagram-ditaamini = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "13h65bfbq7hc7z3kqn0m28w9c6ap7fikpjcvsdga6jg01slb4c56";
-      type = "gem";
-    };
-    version = "1.0.3";
-  };
-  asciidoctor-diagram-plantuml = {
-    dependencies = [ "asciidoctor-diagram-batik" ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "173mp5vnzvn3yv9fw0p66rsbxaip9lhphw22yn19l62d1drlmhia";
-      type = "gem";
-    };
-    version = "1.2024.6";
-  };
-  asciidoctor-epub3 = {
-    dependencies = [
-      "asciidoctor"
-      "gepub"
-      "mime-types"
-      "sass"
-    ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "1yn2nhr7fr5rx7fn0nhw44gf7iampiy53bw59agpfl7h2dyazjll";
-      type = "gem";
-    };
-    version = "2.1.3";
-  };
-  asciidoctor-html5s = {
-    dependencies = [
-      "asciidoctor"
-      "thread_safe"
-    ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "1zfbfcqyrsk8bnd526ang3b4j3m5pbns7x3fdxarrm8vv1qplss1";
-      type = "gem";
-    };
-    version = "0.5.1";
-  };
-  asciidoctor-mathematical = {
-    dependencies = [
-      "asciidoctor"
-      "asciimath"
-      "mathematical"
-    ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "1lxfq7qn3ql642pva6jh3h1abm9j9daxg5icfn1h73k6cjsmcisp";
-      type = "gem";
-    };
-    version = "0.3.5";
-  };
-  asciidoctor-multipage = {
-    dependencies = [ "asciidoctor" ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "1hjqqiibqrmx0147m8b372s57rmhixmpxgv4kwdpnkqbkqgykh7i";
-      type = "gem";
-    };
-    version = "0.0.19";
-  };
-  asciidoctor-pdf = {
-    dependencies = [
-      "asciidoctor"
-      "concurrent-ruby"
-      "matrix"
-      "prawn"
-      "prawn-icon"
-      "prawn-svg"
-      "prawn-table"
-      "prawn-templates"
-      "treetop"
-      "ttfunk"
-    ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "1ybkw3xjv75xsc0wbwg76bk83sfspr50k2phshpvh9ynchli8jh3";
-      type = "gem";
-    };
-    version = "2.3.19";
-  };
-  asciidoctor-reducer = {
-    dependencies = [ "asciidoctor" ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "1fbrk97mdn26zk118dav2ckyiw6kgrlbkkhdcasawsl42hj16slw";
-      type = "gem";
-    };
-    version = "1.0.6";
-  };
-  asciidoctor-revealjs = {
-    dependencies = [ "asciidoctor" ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0jgazcfzn577xlichfj0rvci0fayp63xcng11ss9mmwqgk48ri53";
-      type = "gem";
-    };
-    version = "5.1.0";
-  };
-  asciimath = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "1ny2qql3lgh7gx54psji2lm4mmbwyiwy00a17w26rjyh6cy55491";
-      type = "gem";
-    };
-    version = "2.0.5";
-  };
-  bibtex-ruby = {
-    dependencies = [
-      "latex-decode"
-      "racc"
-    ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "1ggx2j1gi46f1a6p45l1abk3nryfg1pj0cdlyrnilnqqpr1cfc96";
-      type = "gem";
-    };
-    version = "6.1.0";
-  };
-  citeproc = {
-    dependencies = [ "namae" ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "13vl5sjmksk5a8kjcqnjxh7kn9gn1n4f9p1rvqfgsfhs54p0m6l2";
-      type = "gem";
-    };
-    version = "1.0.10";
-  };
-  citeproc-ruby = {
-    dependencies = [
-      "citeproc"
-      "csl"
-    ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0a8ahyhhmdinl4kcyv51r74ipnclmfyz4zjv366dns8v49n5vkk3";
-      type = "gem";
-    };
-    version = "1.1.14";
-  };
-  coderay = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0jvxqxzply1lwp7ysn94zjhh57vc14mcshw1ygw14ib8lhc00lyw";
-      type = "gem";
-    };
-    version = "1.1.3";
-  };
-  concurrent-ruby = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0chwfdq2a6kbj6xz9l6zrdfnyghnh32si82la1dnpa5h75ir5anl";
-      type = "gem";
-    };
-    version = "1.3.4";
-  };
-  csl = {
-    dependencies = [
-      "namae"
-      "rexml"
-    ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0n8iqmzvvqy2b1wfr4c7yj28x4z3zgm36628y8ybl49dgnmjycrk";
-      type = "gem";
-    };
-    version = "1.6.0";
-  };
-  csl-styles = {
-    dependencies = [ "csl" ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0l29qlk7i74088fpba5iqhhgiqkj7glcmc42nbmvgqysx577nag8";
-      type = "gem";
-    };
-    version = "1.0.1.11";
-  };
-  css_parser = {
-    dependencies = [ "addressable" ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "17i0fn99kswvfps8r698zw2cr16rc98xdrl0d26y36rv3vhdqh0r";
-      type = "gem";
-    };
-    version = "1.19.1";
-  };
-  ffi = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "07139870npj59jnl8vmk39ja3gdk3fb5z9vc0lf32y2h891hwqsi";
-      type = "gem";
-    };
-    version = "1.17.0";
-  };
-  gepub = {
-    dependencies = [
-      "nokogiri"
-      "rubyzip"
-    ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "08fny807zd4700f263ckc76bladjipsniyk3clv8a7x76x3fqshx";
-      type = "gem";
-    };
-    version = "1.0.15";
-  };
-  hashery = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0qj8815bf7q6q7llm5rzdz279gzmpqmqqicxnzv066a020iwqffj";
-      type = "gem";
-    };
-    version = "2.1.2";
-  };
-  latex-decode = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "1y5xn3zwghpqr6lvs4s0mn5knms8zw3zk7jb58zkkiagb386nq72";
-      type = "gem";
-    };
-    version = "0.4.0";
-  };
-  logger = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0lwncq2rf8gm79g2rcnnyzs26ma1f4wnfjm6gs4zf2wlsdz5in9s";
-      type = "gem";
-    };
-    version = "1.6.1";
-  };
-  mathematical = {
-    dependencies = [ "ruby-enum" ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0y103dvfjswm5r0xafyjrw6ybvz1qrqfa4lvpk9gdhbzwpaiwy4r";
-      type = "gem";
-    };
-    version = "1.6.20";
-  };
-  matrix = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "1h2cgkpzkh3dd0flnnwfq6f3nl2b1zff9lvqz8xs853ssv5kq23i";
-      type = "gem";
-    };
-    version = "0.4.2";
-  };
-  mime-types = {
-    dependencies = [
-      "logger"
-      "mime-types-data"
-    ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0r34mc3n7sxsbm9mzyzy8m3dvq7pwbryyc8m452axkj0g2axnwbg";
-      type = "gem";
-    };
-    version = "3.6.0";
-  };
-  mime-types-data = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "06dbn0j13jwdrmlvrjd50mxqrjlkh3lvxp0afh4glyzbliqvqpsd";
-      type = "gem";
-    };
-    version = "3.2024.1001";
-  };
-  mini_portile2 = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "1q1f2sdw3y3y9mnym9dhjgsjr72sq975cfg5c4yx7gwv8nmzbvhk";
-      type = "gem";
-    };
-    version = "2.8.7";
-  };
-  namae = {
-    dependencies = [ "racc" ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "17fmp6p74ai2w984xayv3kz2nh44w81hqqvn4cfrim3g115wwh9m";
-      type = "gem";
-    };
-    version = "1.2.0";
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
-      sha256 = "15gysw8rassqgdq3kwgl4mhqmrgh7nk2qvrcqp4ijyqazgywn6gq";
-      type = "gem";
-    };
-    version = "1.16.7";
-  };
-  pdf-core = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "1fz0yj4zrlii2j08kaw11j769s373ayz8jrdhxwwjzmm28pqndjg";
-      type = "gem";
-    };
-    version = "0.9.0";
-  };
-  pdf-reader = {
-    dependencies = [
-      "Ascii85"
-      "afm"
-      "hashery"
-      "ruby-rc4"
-      "ttfunk"
-    ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0n0pp7blk3np3fqsb54l34fsamrww80cp3dhlhskfayg7542mrv1";
-      type = "gem";
-    };
-    version = "2.12.0";
-  };
-  polyglot = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "1bqnxwyip623d8pr29rg6m8r0hdg08fpr2yb74f46rn1wgsnxmjr";
-      type = "gem";
-    };
-    version = "0.3.5";
-  };
-  prawn = {
-    dependencies = [
-      "pdf-core"
-      "ttfunk"
-    ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "1g9avv2rprsjisdk137s9ljr05r7ajhm78hxa1vjsv0jyx22f1l2";
-      type = "gem";
-    };
-    version = "2.4.0";
-  };
-  prawn-icon = {
-    dependencies = [ "prawn" ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "1xdnjik5zinnkjavmybbh2s52wzcpb8hzaqckiv0mxp0vs0x9j6s";
-      type = "gem";
-    };
-    version = "3.0.0";
-  };
-  prawn-svg = {
-    dependencies = [
-      "css_parser"
-      "matrix"
-      "prawn"
-      "rexml"
-    ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "143sfwadbdrgi57am8ikalryjijdyl82h2sdc1cns3wl6b9pkzxg";
-      type = "gem";
-    };
-    version = "0.34.2";
-  };
-  prawn-table = {
-    dependencies = [ "prawn" ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "1nxd6qmxqwl850icp18wjh5k0s3amxcajdrkjyzpfgq0kvilcv9k";
-      type = "gem";
-    };
-    version = "0.2.2";
-  };
-  prawn-templates = {
-    dependencies = [
-      "pdf-reader"
-      "prawn"
-    ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "1w9irn3rllm992c6j7fsx81gg539i7yy8zfddyw7q53hnlys0yhi";
-      type = "gem";
-    };
-    version = "0.1.2";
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
-  "pygments.rb" = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "14xhvfnj188pypy6pxj29hrn60pznv6dc4ycdgyd6jv2d769wwj1";
-      type = "gem";
-    };
-    version = "3.0.0";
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
-  rb-fsevent = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "1zmf31rnpm8553lqwibvv3kkx0v7majm1f341xbxc0bk5sbhp423";
-      type = "gem";
-    };
-    version = "0.11.2";
-  };
-  rb-inotify = {
-    dependencies = [ "ffi" ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0vmy8xgahixcz6hzwy4zdcyn2y6d6ri8dqv5xccgzc1r292019x0";
-      type = "gem";
-    };
-    version = "0.11.1";
-  };
-  rexml = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "1j9p66pmfgxnzp76ksssyfyqqrg7281dyi3xyknl3wwraaw7a66p";
-      type = "gem";
-    };
-    version = "3.3.9";
-  };
-  rouge = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0r0b48945hakgy0y7lg6h1bb7pkfz8jqd0r6777f80ij3sansvbs";
-      type = "gem";
-    };
-    version = "4.4.0";
-  };
-  ruby-enum = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "1ry6ha94a5jqbj5y3x9k0szyy3jgnsfyxvva98nivg6yx1dfyrz7";
-      type = "gem";
-    };
-    version = "1.0.0";
-  };
-  ruby-rc4 = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "00vci475258mmbvsdqkmqadlwn6gj9m01sp7b5a3zd90knil1k00";
-      type = "gem";
-    };
-    version = "0.1.5";
-  };
-  rubyzip = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0grps9197qyxakbpw02pda59v45lfgbgiyw48i0mq9f2bn9y6mrz";
-      type = "gem";
-    };
-    version = "2.3.2";
-  };
-  sass = {
-    dependencies = [ "sass-listen" ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0p95lhs0jza5l7hqci1isflxakz83xkj97lkvxl919is0lwhv2w0";
-      type = "gem";
-    };
-    version = "3.7.4";
-  };
-  sass-listen = {
-    dependencies = [
-      "rb-fsevent"
-      "rb-inotify"
-    ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0xw3q46cmahkgyldid5hwyiwacp590zj2vmswlll68ryvmvcp7df";
-      type = "gem";
-    };
-    version = "4.0.0";
-  };
-  thread_safe = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0nmhcgq6cgz44srylra07bmaw99f5271l0dpsvl5f75m44l0gmwy";
-      type = "gem";
-    };
-    version = "0.3.6";
-  };
-  treetop = {
-    dependencies = [ "polyglot" ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0adc8qblz8ii668r3rksjx83p675iryh52rvdvysimx2hkbasj7d";
-      type = "gem";
-    };
-    version = "1.6.12";
-  };
-  ttfunk = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "15iaxz9iak5643bq2bc0jkbjv8w2zn649lxgvh5wg48q9d4blw13";
-      type = "gem";
-    };
-    version = "1.7.0";
-  };
-}
diff --git a/pkgs/tools/typesetting/asciidoctor/Gemfile b/pkgs/tools/typesetting/asciidoctor/Gemfile
deleted file mode 100644
index a485cb2e12c3..000000000000
--- a/pkgs/tools/typesetting/asciidoctor/Gemfile
+++ /dev/null
@@ -1,7 +0,0 @@
-source 'https://rubygems.org'
-gem 'asciidoctor'
-gem 'asciidoctor-pdf'
-gem 'coderay'
-gem 'pygments.rb'
-gem 'rouge'
-gem 'tilt'
diff --git a/pkgs/tools/typesetting/asciidoctor/Gemfile.lock b/pkgs/tools/typesetting/asciidoctor/Gemfile.lock
deleted file mode 100644
index 0a8b2fae43fd..000000000000
--- a/pkgs/tools/typesetting/asciidoctor/Gemfile.lock
+++ /dev/null
@@ -1,71 +0,0 @@
-GEM
-  remote: https://rubygems.org/
-  specs:
-    Ascii85 (1.1.1)
-    addressable (2.8.7)
-      public_suffix (>= 2.0.2, < 7.0)
-    afm (0.2.2)
-    asciidoctor (2.0.23)
-    asciidoctor-pdf (2.3.19)
-      asciidoctor (~> 2.0)
-      concurrent-ruby (~> 1.1)
-      matrix (~> 0.4)
-      prawn (~> 2.4.0)
-      prawn-icon (~> 3.0.0)
-      prawn-svg (~> 0.34.0)
-      prawn-table (~> 0.2.0)
-      prawn-templates (~> 0.1.0)
-      treetop (~> 1.6.0)
-      ttfunk (~> 1.7.0)
-    coderay (1.1.3)
-    concurrent-ruby (1.3.4)
-    css_parser (1.19.1)
-      addressable
-    hashery (2.1.2)
-    matrix (0.4.2)
-    pdf-core (0.9.0)
-    pdf-reader (2.12.0)
-      Ascii85 (~> 1.0)
-      afm (~> 0.2.1)
-      hashery (~> 2.0)
-      ruby-rc4
-      ttfunk
-    polyglot (0.3.5)
-    prawn (2.4.0)
-      pdf-core (~> 0.9.0)
-      ttfunk (~> 1.7)
-    prawn-icon (3.0.0)
-      prawn (>= 1.1.0, < 3.0.0)
-    prawn-svg (0.34.2)
-      css_parser (~> 1.6)
-      matrix (~> 0.4.2)
-      prawn (>= 0.11.1, < 3)
-      rexml (~> 3.2)
-    prawn-table (0.2.2)
-      prawn (>= 1.3.0, < 3.0.0)
-    prawn-templates (0.1.2)
-      pdf-reader (~> 2.0)
-      prawn (~> 2.2)
-    public_suffix (6.0.1)
-    pygments.rb (3.0.0)
-    rexml (3.3.9)
-    rouge (4.4.0)
-    ruby-rc4 (0.1.5)
-    tilt (2.4.0)
-    treetop (1.6.12)
-      polyglot (~> 0.3)
-    ttfunk (1.7.0)
-
-PLATFORMS
-  ruby
-
-DEPENDENCIES
-  asciidoctor
-  asciidoctor-pdf
-  coderay
-  pygments.rb
-  rouge
-  tilt
-
-BUNDLED WITH
-   2.5.16
diff --git a/pkgs/tools/typesetting/asciidoctor/default.nix b/pkgs/tools/typesetting/asciidoctor/default.nix
deleted file mode 100644
index 43218736abc1..000000000000
--- a/pkgs/tools/typesetting/asciidoctor/default.nix
+++ /dev/null
@@ -1,30 +0,0 @@
-{
-  lib,
-  bundlerApp,
-  bundlerUpdateScript,
-}:
-
-bundlerApp {
-  pname = "asciidoctor";
-  gemdir = ./.;
-
-  exes = [
-    "asciidoctor"
-    "asciidoctor-pdf"
-  ];
-
-  passthru = {
-    updateScript = bundlerUpdateScript "asciidoctor";
-  };
-
-  meta = with lib; {
-    description = "Faster Asciidoc processor written in Ruby";
-    homepage = "https://asciidoctor.org/";
-    license = licenses.mit;
-    maintainers = with maintainers; [
-      gpyh
-      nicknovitski
-    ];
-    platforms = platforms.unix;
-  };
-}
diff --git a/pkgs/tools/typesetting/asciidoctor/gemset.nix b/pkgs/tools/typesetting/asciidoctor/gemset.nix
deleted file mode 100644
index 675e85555138..000000000000
--- a/pkgs/tools/typesetting/asciidoctor/gemset.nix
+++ /dev/null
@@ -1,300 +0,0 @@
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
-  afm = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "06kj9hgd0z8pj27bxp2diwqh6fv7qhwwm17z64rhdc4sfn76jgn8";
-      type = "gem";
-    };
-    version = "0.2.2";
-  };
-  Ascii85 = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "1c62cx96r0v265mywnlik43qx0wf6bjbzl54qa47x6dzjg861mvk";
-      type = "gem";
-    };
-    version = "1.1.1";
-  };
-  asciidoctor = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "1wyxgwmnz9bw377r3lba26b090hbsq9qnbw8575a1prpy83qh82j";
-      type = "gem";
-    };
-    version = "2.0.23";
-  };
-  asciidoctor-pdf = {
-    dependencies = [
-      "asciidoctor"
-      "concurrent-ruby"
-      "matrix"
-      "prawn"
-      "prawn-icon"
-      "prawn-svg"
-      "prawn-table"
-      "prawn-templates"
-      "treetop"
-      "ttfunk"
-    ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "1ybkw3xjv75xsc0wbwg76bk83sfspr50k2phshpvh9ynchli8jh3";
-      type = "gem";
-    };
-    version = "2.3.19";
-  };
-  coderay = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0jvxqxzply1lwp7ysn94zjhh57vc14mcshw1ygw14ib8lhc00lyw";
-      type = "gem";
-    };
-    version = "1.1.3";
-  };
-  concurrent-ruby = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0chwfdq2a6kbj6xz9l6zrdfnyghnh32si82la1dnpa5h75ir5anl";
-      type = "gem";
-    };
-    version = "1.3.4";
-  };
-  css_parser = {
-    dependencies = [ "addressable" ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "17i0fn99kswvfps8r698zw2cr16rc98xdrl0d26y36rv3vhdqh0r";
-      type = "gem";
-    };
-    version = "1.19.1";
-  };
-  hashery = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0qj8815bf7q6q7llm5rzdz279gzmpqmqqicxnzv066a020iwqffj";
-      type = "gem";
-    };
-    version = "2.1.2";
-  };
-  matrix = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "1h2cgkpzkh3dd0flnnwfq6f3nl2b1zff9lvqz8xs853ssv5kq23i";
-      type = "gem";
-    };
-    version = "0.4.2";
-  };
-  pdf-core = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "1fz0yj4zrlii2j08kaw11j769s373ayz8jrdhxwwjzmm28pqndjg";
-      type = "gem";
-    };
-    version = "0.9.0";
-  };
-  pdf-reader = {
-    dependencies = [
-      "Ascii85"
-      "afm"
-      "hashery"
-      "ruby-rc4"
-      "ttfunk"
-    ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0n0pp7blk3np3fqsb54l34fsamrww80cp3dhlhskfayg7542mrv1";
-      type = "gem";
-    };
-    version = "2.12.0";
-  };
-  polyglot = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "1bqnxwyip623d8pr29rg6m8r0hdg08fpr2yb74f46rn1wgsnxmjr";
-      type = "gem";
-    };
-    version = "0.3.5";
-  };
-  prawn = {
-    dependencies = [
-      "pdf-core"
-      "ttfunk"
-    ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "1g9avv2rprsjisdk137s9ljr05r7ajhm78hxa1vjsv0jyx22f1l2";
-      type = "gem";
-    };
-    version = "2.4.0";
-  };
-  prawn-icon = {
-    dependencies = [ "prawn" ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "1xdnjik5zinnkjavmybbh2s52wzcpb8hzaqckiv0mxp0vs0x9j6s";
-      type = "gem";
-    };
-    version = "3.0.0";
-  };
-  prawn-svg = {
-    dependencies = [
-      "css_parser"
-      "matrix"
-      "prawn"
-      "rexml"
-    ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "143sfwadbdrgi57am8ikalryjijdyl82h2sdc1cns3wl6b9pkzxg";
-      type = "gem";
-    };
-    version = "0.34.2";
-  };
-  prawn-table = {
-    dependencies = [ "prawn" ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "1nxd6qmxqwl850icp18wjh5k0s3amxcajdrkjyzpfgq0kvilcv9k";
-      type = "gem";
-    };
-    version = "0.2.2";
-  };
-  prawn-templates = {
-    dependencies = [
-      "pdf-reader"
-      "prawn"
-    ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "1w9irn3rllm992c6j7fsx81gg539i7yy8zfddyw7q53hnlys0yhi";
-      type = "gem";
-    };
-    version = "0.1.2";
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
-  "pygments.rb" = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "14xhvfnj188pypy6pxj29hrn60pznv6dc4ycdgyd6jv2d769wwj1";
-      type = "gem";
-    };
-    version = "3.0.0";
-  };
-  rexml = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "1j9p66pmfgxnzp76ksssyfyqqrg7281dyi3xyknl3wwraaw7a66p";
-      type = "gem";
-    };
-    version = "3.3.9";
-  };
-  rouge = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0r0b48945hakgy0y7lg6h1bb7pkfz8jqd0r6777f80ij3sansvbs";
-      type = "gem";
-    };
-    version = "4.4.0";
-  };
-  ruby-rc4 = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "00vci475258mmbvsdqkmqadlwn6gj9m01sp7b5a3zd90knil1k00";
-      type = "gem";
-    };
-    version = "0.1.5";
-  };
-  tilt = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0kds7wkxmb038cwp6ravnwn8k65ixc68wpm8j5jx5bhx8ndg4x6z";
-      type = "gem";
-    };
-    version = "2.4.0";
-  };
-  treetop = {
-    dependencies = [ "polyglot" ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0adc8qblz8ii668r3rksjx83p675iryh52rvdvysimx2hkbasj7d";
-      type = "gem";
-    };
-    version = "1.6.12";
-  };
-  ttfunk = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "15iaxz9iak5643bq2bc0jkbjv8w2zn649lxgvh5wg48q9d4blw13";
-      type = "gem";
-    };
-    version = "1.7.0";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fb4bfd837e90..d5376fb16681 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2481,10 +2481,6 @@ with pkgs;
     enableExtraPlugins = true;
   };
 
-  asciidoctor = callPackage ../tools/typesetting/asciidoctor { };
-
-  asciidoctor-with-extensions = callPackage ../tools/typesetting/asciidoctor-with-extensions { };
-
   b2sum = callPackage ../tools/security/b2sum {
     inherit (llvmPackages) openmp;
   };
