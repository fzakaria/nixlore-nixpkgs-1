From: "Leona Maroni" <dev@leona.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gitlab: update ruby and downgrade nodejs to meet upstreams recommendations
Date: Mon, 03 Mar 2025 19:39:12 +0000
Message-ID: <386816.patch.5e9cd21ec1ad@nixpkgs.nixlore.dev>
In-Reply-To: <386816@nixpkgs.nixlore.dev>
References: <386816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386816/commits/5e9cd21ec1ad6b375808dd7cea2737af21a40cd7
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e52c2a6869829a8b2c3feaca2bbffefcfaf63564)
---
 pkgs/applications/version-management/gitlab/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/version-management/gitlab/default.nix b/pkgs/applications/version-management/gitlab/default.nix
index a784b9e22780..e74b60d0e0df 100644
--- a/pkgs/applications/version-management/gitlab/default.nix
+++ b/pkgs/applications/version-management/gitlab/default.nix
@@ -11,9 +11,9 @@
   makeWrapper,
   nettools,
   nixosTests,
-  nodejs,
+  nodejs_20,
   replace,
-  ruby_3_2,
+  ruby_3_3,
   stdenv,
   tzdata,
   yarn,
@@ -53,7 +53,7 @@ let
 
   rubyEnv = bundlerEnv rec {
     name = "gitlab-env-${version}";
-    ruby = ruby_3_2;
+    ruby = ruby_3_3;
     gemdir = ./rubyEnv;
     gemset = import (gemdir + "/gemset.nix") src;
     gemConfig = defaultGemConfig // {
@@ -150,7 +150,7 @@ let
     nativeBuildInputs = [
       rubyEnv.wrappedRuby
       rubyEnv.bundler
-      nodejs
+      nodejs_20
       yarn
       git
       cacert
