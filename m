From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/25] mpdcron: regen lockfiles to fix build
Date: Mon, 27 Jan 2025 21:50:05 +0000
Message-ID: <377415.patch.2f5c339a1493@nixpkgs.nixlore.dev>
In-Reply-To: <377415@nixpkgs.nixlore.dev>
References: <377415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377415/commits/2f5c339a1493d48df71ccc88bba5f26679b0ce9e
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mp/mpdcron/Gemfile.lock | 34 ++++++++++++++++++++++----
 pkgs/by-name/mp/mpdcron/gemset.nix   | 36 ++++++++++++++--------------
 2 files changed, 48 insertions(+), 22 deletions(-)

diff --git a/pkgs/by-name/mp/mpdcron/Gemfile.lock b/pkgs/by-name/mp/mpdcron/Gemfile.lock
index 603a9cfdafb1..81db47feff53 100644
--- a/pkgs/by-name/mp/mpdcron/Gemfile.lock
+++ b/pkgs/by-name/mp/mpdcron/Gemfile.lock
@@ -1,15 +1,41 @@
 GEM
   remote: https://rubygems.org/
   specs:
-    mini_portile2 (2.4.0)
-    nokogiri (1.10.3)
-      mini_portile2 (~> 2.4.0)
+    mini_portile2 (2.8.8)
+    nokogiri (1.18.3)
+      mini_portile2 (~> 2.8.2)
+      racc (~> 1.4)
+    nokogiri (1.18.3-aarch64-linux-gnu)
+      racc (~> 1.4)
+    nokogiri (1.18.3-aarch64-linux-musl)
+      racc (~> 1.4)
+    nokogiri (1.18.3-arm-linux-gnu)
+      racc (~> 1.4)
+    nokogiri (1.18.3-arm-linux-musl)
+      racc (~> 1.4)
+    nokogiri (1.18.3-arm64-darwin)
+      racc (~> 1.4)
+    nokogiri (1.18.3-x86_64-darwin)
+      racc (~> 1.4)
+    nokogiri (1.18.3-x86_64-linux-gnu)
+      racc (~> 1.4)
+    nokogiri (1.18.3-x86_64-linux-musl)
+      racc (~> 1.4)
+    racc (1.8.1)
 
 PLATFORMS
+  aarch64-linux-gnu
+  aarch64-linux-musl
+  arm-linux-gnu
+  arm-linux-musl
+  arm64-darwin
   ruby
+  x86_64-darwin
+  x86_64-linux-gnu
+  x86_64-linux-musl
 
 DEPENDENCIES
   nokogiri
 
 BUNDLED WITH
-   2.1.4
+   2.6.2
diff --git a/pkgs/by-name/mp/mpdcron/gemset.nix b/pkgs/by-name/mp/mpdcron/gemset.nix
index 4a42bdef22c0..b5949dd22930 100644
--- a/pkgs/by-name/mp/mpdcron/gemset.nix
+++ b/pkgs/by-name/mp/mpdcron/gemset.nix
@@ -4,33 +4,33 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "15zplpfw3knqifj9bpf604rb3wc1vhq6363pd6lvhayng8wql5vy";
+      sha256 = "0x8asxl83msn815lwmb2d7q5p29p7drhjv5va0byhk60v9n16iwf";
       type = "gem";
     };
-    version = "2.4.0";
+    version = "2.8.8";
   };
   nokogiri = {
-    dependencies = [ "mini_portile2" ];
+    dependencies = [
+      "mini_portile2"
+      "racc"
+    ];
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "02bjydih0j515szfv9mls195cvpyidh6ixm7dwbl3s2sbaxxk5s4";
+      sha256 = "0npx535cs8qc33n0lpbbwl0p9fi3a5bczn6ayqhxvknh9yqw77vb";
       type = "gem";
     };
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
+    version = "1.18.3";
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
   };
 }
