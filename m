From: "FlafyDev" <flafyarazi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 31/32] pub2nix: Add disclaimer why not to use fetchTarball
Date: Wed, 25 Oct 2023 13:49:53 +0000
Message-ID: <263345.patch.65b0c270c2c5@nixpkgs.nixlore.dev>
In-Reply-To: <263345@nixpkgs.nixlore.dev>
References: <263345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263345/commits/65b0c270c2c5b74c37855090678f94a8ca4de116
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/dart/pub2nix/pubspec-lock.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/build-support/dart/pub2nix/pubspec-lock.nix b/pkgs/build-support/dart/pub2nix/pubspec-lock.nix
index fac096de31f7..e1ab4d7d2359 100644
--- a/pkgs/build-support/dart/pub2nix/pubspec-lock.nix
+++ b/pkgs/build-support/dart/pub2nix/pubspec-lock.nix
@@ -48,6 +48,8 @@ let
     (lib.genAttrs (builtins.attrValues dependencyTypes) (dependencyType: [ ]))
     pubspecLock.packages;
 
+  # fetchTarball fails with "tarball contains an unexpected number of top-level files". This is a workaround.
+  # https://discourse.nixos.org/t/fetchtarball-with-multiple-top-level-directories-fails/20556
   mkHostedDependencySource = name: details:
     let
       archive = fetchurl {
