From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] facter: Add base64 gem to Gemfile in preparation for Ruby 3.4
Date: Mon, 12 May 2025 13:46:12 +0000
Message-ID: <406461.patch.18720d0fb03d@nixpkgs.nixlore.dev>
In-Reply-To: <406461@nixpkgs.nixlore.dev>
References: <406461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406461/commits/18720d0fb03de58007119c5e85d9c94b05949676
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/facter/Gemfile      |  2 ++
 pkgs/by-name/fa/facter/Gemfile.lock |  4 +++-
 pkgs/by-name/fa/facter/gemset.nix   | 10 ++++++++++
 3 files changed, 15 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/fa/facter/Gemfile b/pkgs/by-name/fa/facter/Gemfile
index eff7af10b5d6..60241d1f5bad 100644
--- a/pkgs/by-name/fa/facter/Gemfile
+++ b/pkgs/by-name/fa/facter/Gemfile
@@ -3,3 +3,5 @@
 source "https://rubygems.org"
 
 gem "facter"
+
+gem "base64", "~> 0.2.0"
diff --git a/pkgs/by-name/fa/facter/Gemfile.lock b/pkgs/by-name/fa/facter/Gemfile.lock
index 1af6d837a747..9076f7d31935 100644
--- a/pkgs/by-name/fa/facter/Gemfile.lock
+++ b/pkgs/by-name/fa/facter/Gemfile.lock
@@ -1,6 +1,7 @@
 GEM
   remote: https://rubygems.org/
   specs:
+    base64 (0.2.0)
     facter (4.10.0)
       hocon (~> 1.3)
       thor (>= 1.0.1, < 1.3)
@@ -11,7 +12,8 @@ PLATFORMS
   ruby
 
 DEPENDENCIES
+  base64 (~> 0.2.0)
   facter
 
 BUNDLED WITH
-   2.5.16
+   2.6.6
diff --git a/pkgs/by-name/fa/facter/gemset.nix b/pkgs/by-name/fa/facter/gemset.nix
index 82645059d61d..beed828ffde0 100644
--- a/pkgs/by-name/fa/facter/gemset.nix
+++ b/pkgs/by-name/fa/facter/gemset.nix
@@ -1,4 +1,14 @@
 {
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
   facter = {
     dependencies = [
       "hocon"
