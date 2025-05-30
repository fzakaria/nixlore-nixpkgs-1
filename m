From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] discourse.discourseAllPlugins.tests: fix tehe val
Date: Fri, 30 May 2025 21:14:56 +0000
Message-ID: <412479.patch.0fab4d1ee7cb@nixpkgs.nixlore.dev>
In-Reply-To: <412479@nixpkgs.nixlore.dev>
References: <412479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412479/commits/0fab4d1ee7cbbf438f60c40e6b857180637c01c5
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the change the eval fails as:

    $ nix build --no-link -f. discourse.discourseAllPlugins.tests
    error:
       … from call site
         at pkgs/servers/web-apps/discourse/default.nix:436:15:
          435|       ruby = rubyEnv.wrappedRuby;
          436|       tests = import ../../../../nixos/tests/discourse.nix {
             |               ^
          437|         inherit (stdenv) system;

       error: function 'anonymous lambda' called without required argument 'lib'
       at nixos/tests/discourse.nix:6:1:
            5|
            6| {
             | ^
            7|   package,
---
 pkgs/servers/web-apps/discourse/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/web-apps/discourse/default.nix b/pkgs/servers/web-apps/discourse/default.nix
index 9cdc0889e307..0d6cd01b9b8f 100644
--- a/pkgs/servers/web-apps/discourse/default.nix
+++ b/pkgs/servers/web-apps/discourse/default.nix
@@ -435,6 +435,7 @@ let
       ruby = rubyEnv.wrappedRuby;
       tests = import ../../../../nixos/tests/discourse.nix {
         inherit (stdenv) system;
+        inherit lib;
         inherit pkgs;
         package = pkgs.discourse.override args;
       };
