From: =?utf-8?q?Stanis=C5=82aw_Pitucha?= <git@viraptor.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rubyPackages.nio4r: fix older versions with new llvm
Date: Thu, 30 Nov 2023 23:09:58 +0000
Message-ID: <271304.patch.ee009828cd0a@nixpkgs.nixlore.dev>
In-Reply-To: <271304@nixpkgs.nixlore.dev>
References: <271304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271304/commits/ee009828cd0ac3c00945ff11f6e423eb24ab6146
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ruby-modules/gem-config/default.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/development/ruby-modules/gem-config/default.nix b/pkgs/development/ruby-modules/gem-config/default.nix
index 5a3ec1f68469..416f3399da67 100644
--- a/pkgs/development/ruby-modules/gem-config/default.nix
+++ b/pkgs/development/ruby-modules/gem-config/default.nix
@@ -554,6 +554,18 @@ in
     ];
   };
 
+  nio4r = attrs:
+    lib.optionalAttrs ((lib.versionOlder attrs.version "2.5.9") && stdenv.cc.cc.isClang) {
+      dontBuild = false;
+      patches = [
+        (fetchpatch {
+          # fix building older versions with new LLVM
+          url = "https://github.com/socketry/nio4r/commit/dd69a1c053bf13a580ec6a4e392c15c269239fd6.patch";
+          hash = "sha256-rvOBBa2Pok95pwI9T2WaNFzHJPgsPUq8O08PIJCH8zk=";
+        })
+      ];
+    };
+
   nokogiri = attrs: {
     buildFlags = [
       "--use-system-libraries"
