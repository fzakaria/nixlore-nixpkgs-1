From: "EwuUwe" <xaver.oswald@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gnuradio3_8: fix swig version
Date: Mon, 14 Oct 2024 08:05:36 +0000
Message-ID: <348477.patch.26fe643ad8df@nixpkgs.nixlore.dev>
In-Reply-To: <348477@nixpkgs.nixlore.dev>
References: <348477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348477/commits/26fe643ad8df666c848d58566fac5f6026d69d0d
X-GitHub-Login: EwuUwe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/radio/gnuradio/3.8.nix | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/radio/gnuradio/3.8.nix b/pkgs/applications/radio/gnuradio/3.8.nix
index eff84e655fdb..d18898190f9e 100644
--- a/pkgs/applications/radio/gnuradio/3.8.nix
+++ b/pkgs/applications/radio/gnuradio/3.8.nix
@@ -34,6 +34,7 @@
 , cairo
 , qt5
 , libsForQt5
+, pcre
 # Features available to override, the list of them is in featuresInfo. They
 # are all turned on by default.
 , features ? {}
@@ -44,6 +45,17 @@
 }:
 
 let
+  swig3 = ((swig.overrideAttrs (old: rec {
+  version = "3.0.12";
+  src = fetchFromGitHub {
+    owner = "swig";
+    repo = "swig";
+    rev = "rel-${version}";
+    sha256 = "1wyffskbkzj5zyhjnnpip80xzsjcr3p0q5486z3wdwabnysnhn8n";
+  };
+})).override
+  { pcre2 = pcre; });
+
   sourceSha256 = "sha256-p4VFjTE0GXmdA7QGhWSUzO/WxJ+8Dq3JEnOABtQtJUU=";
   featuresInfo = {
     # Needed always
@@ -83,7 +95,7 @@ let
     python-support = {
       pythonRuntime = [ python.pkgs.six ];
       native = [
-        swig
+        swig3
         python
       ];
       cmakeEnableFlag = "PYTHON";
@@ -98,7 +110,7 @@ let
     gr-ctrlport = {
       cmakeEnableFlag = "GR_CTRLPORT";
       native = [
-        swig
+        swig3
       ];
       runtime = [
         thrift
