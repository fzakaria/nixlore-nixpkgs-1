From: "Piotr Kwiecinski" <2151333+piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixosTests.discourse: fix eval
Date: Sat, 26 Apr 2025 10:07:58 +0000
Message-ID: <401991.patch.4e38abeb8af8@nixpkgs.nixlore.dev>
In-Reply-To: <401991@nixpkgs.nixlore.dev>
References: <401991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401991/commits/4e38abeb8af8551c747fcceeb16cda411b2b4ae7
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/discourse.nix                   | 6 +++---
 pkgs/servers/web-apps/discourse/default.nix | 2 +-
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/nixos/tests/discourse.nix b/nixos/tests/discourse.nix
index cff71f17a134..817d48b5707b 100644
--- a/nixos/tests/discourse.nix
+++ b/nixos/tests/discourse.nix
@@ -29,7 +29,7 @@ in
   _module.args.package = lib.mkDefault pkgs.discourse;
 
   nodes.discourse =
-    { nodes, ... }:
+    { nodes, pkgs, ... }:
     {
       virtualisation.memorySize = 2048;
       virtualisation.cores = 4;
@@ -62,7 +62,7 @@ in
 
       services.discourse = {
         enable = true;
-        inherit admin;
+        inherit admin package;
         hostname = discourseDomain;
         sslCertificate = "${certs.${discourseDomain}.cert}";
         sslCertificateKey = "${certs.${discourseDomain}.key}";
@@ -87,7 +87,7 @@ in
     };
 
   nodes.client =
-    { nodes, ... }:
+    { nodes, pkgs, ... }:
     {
       imports = [ common/user-account.nix ];
 
diff --git a/pkgs/servers/web-apps/discourse/default.nix b/pkgs/servers/web-apps/discourse/default.nix
index c088be485201..ec1eac272c95 100644
--- a/pkgs/servers/web-apps/discourse/default.nix
+++ b/pkgs/servers/web-apps/discourse/default.nix
@@ -434,7 +434,7 @@ let
       plugins = callPackage ./plugins/all-plugins.nix { inherit mkDiscoursePlugin; };
       ruby = rubyEnv.wrappedRuby;
       tests = import ../../../../nixos/tests/discourse.nix {
-        inherit (stdenv) system;
+        inherit lib;
         inherit pkgs;
         package = pkgs.discourse.override args;
       };
