From: "MidAutumnMoon" <me@418.im>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ruby: add missing recommended `gmp` dependency
Date: Tue, 29 Oct 2024 10:55:21 +0000
Message-ID: <352079.patch.6449ad7c6b91@nixpkgs.nixlore.dev>
In-Reply-To: <352079@nixpkgs.nixlore.dev>
References: <352079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352079/commits/6449ad7c6b915534fd69acd9ae19ff9c662abf28
X-GitHub-Login: MidAutumnMoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/ruby/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/ruby/default.nix b/pkgs/development/interpreters/ruby/default.nix
index ea270b3a7051..2ea556f59fef 100644
--- a/pkgs/development/interpreters/ruby/default.nix
+++ b/pkgs/development/interpreters/ruby/default.nix
@@ -5,6 +5,7 @@
 , buildEnv, bundler, bundix, cargo, rustPlatform, rustc
 , makeBinaryWrapper, buildRubyGem, defaultGemConfig, removeReferencesTo
 , openssl
+, gmp
 , linuxPackages, libsystemtap
 , gitUpdater
 } @ args:
@@ -53,6 +54,7 @@ let
       , buildEnv, bundler, bundix
       , libiconv, libobjc, libunwind, Foundation
       , makeBinaryWrapper, buildRubyGem, defaultGemConfig
+      , gmp
       , baseRuby ? buildPackages.ruby.override {
           docSupport = false;
           rubygemsSupport = false;
@@ -81,7 +83,7 @@ let
           ++ (ops (dtraceSupport && stdenv.hostPlatform.isLinux) [ systemtap libsystemtap ])
           ++ ops yjitSupport [ rustPlatform.cargoSetupHook cargo rustc ]
           ++ op useBaseRuby baseRuby;
-        buildInputs = [ autoconf ]
+        buildInputs = [ autoconf gmp ]
           ++ (op fiddleSupport libffi)
           ++ (ops cursesSupport [ ncurses readline ])
           ++ (op zlibSupport zlib)
