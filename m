From: "Diogo Correia" <me@diogotc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] ruby-modules/gem-config: patch h3 gem to use h3 from nixpkgs
Date: Wed, 09 Jul 2025 18:59:27 +0000
Message-ID: <423867.patch.3fd55724a0fc@nixpkgs.nixlore.dev>
In-Reply-To: <423867@nixpkgs.nixlore.dev>
References: <423867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423867/commits/3fd55724a0fcd5c93d5b703392c9315e34c09c49
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ruby-modules/gem-config/default.nix          | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/pkgs/development/ruby-modules/gem-config/default.nix b/pkgs/development/ruby-modules/gem-config/default.nix
index bebf5ede6bec..d7675aa68318 100644
--- a/pkgs/development/ruby-modules/gem-config/default.nix
+++ b/pkgs/development/ruby-modules/gem-config/default.nix
@@ -91,6 +91,7 @@
   fribidi,
   harfbuzz,
   bison,
+  h3_3,
   flex,
   pango,
   python3,
@@ -639,6 +640,21 @@ in
     '';
   };
 
+  h3 = attrs: {
+    # This gem attempts to build h3 using cmake, but fails because that is not in the path
+    # Use h3 from nixpkgs instead, and reduce closure size by deleting the h3 source code
+    dontBuild = false; # allow applying patches
+    postPatch = ''
+      substituteInPlace ext/h3/Makefile \
+        --replace-fail 'cd src; cmake . -DCMAKE_POLICY_VERSION_MINIMUM=3.5 -DBUILD_SHARED_LIBS=true -DBUILD_FILTERS=OFF -DBUILD_BENCHMARKS=OFF -DENABLE_LINTING=OFF; make' ':'
+      substituteInPlace lib/h3/bindings/base.rb \
+        --replace-fail '__dir__ + "/../../../ext/h3/src/lib"' '"${h3_3}/lib"'
+    '';
+    postInstall = ''
+      rm -rf $out/${ruby.gemPath}/gems/h3-${attrs.version}/ext/h3/src
+    '';
+  };
+
   hiredis-client = attrs: {
     buildInputs = [
       openssl
