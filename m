From: =?utf-8?q?Stanis=C5=82aw_Pitucha?= <git@viraptor.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rubyPackages.sqlite3: fix older builds with new LLVM
Date: Thu, 30 Nov 2023 23:27:27 +0000
Message-ID: <271309.patch.12dd8c6e99b2@nixpkgs.nixlore.dev>
In-Reply-To: <271309@nixpkgs.nixlore.dev>
References: <271309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271309/commits/12dd8c6e99b2ae8cc1f79e6c4a402b3b9ee8dacd
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ruby-modules/gem-config/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/ruby-modules/gem-config/default.nix b/pkgs/development/ruby-modules/gem-config/default.nix
index 5a3ec1f68469..b4fa65684f99 100644
--- a/pkgs/development/ruby-modules/gem-config/default.nix
+++ b/pkgs/development/ruby-modules/gem-config/default.nix
@@ -804,6 +804,15 @@ in
       "--with-sqlite3-include=${sqlite.dev}/include"
       "--with-sqlite3-lib=${sqlite.out}/lib"
     ];
+  } // lib.optionalAttrs stdenv.cc.cc.isClang {
+    patches = [
+      (fetchpatch {
+        # fix building older versions with new LLVM
+        url = "https://github.com/sparklemotion/sqlite3-ruby/commit/abdbfd5f5d2feb5ec280811b10c8fc0dc14a6729.patch";
+        hash = "sha256-vaJy00WdjzHR0bVc3tlY3caixuH51rETinS3JeySKqs=";
+      })
+    ];
+    dontBuild = false;
   };
 
   rb-readline = attrs: {
