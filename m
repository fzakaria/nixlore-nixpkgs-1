From: "Patrick Steinhardt" <ps@pks.im>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] global: use IOTty instead of IOPty
Date: Mon, 30 Dec 2024 09:11:40 +0000
Message-ID: <369330.patch.6233b058d803@nixpkgs.nixlore.dev>
In-Reply-To: <369330@nixpkgs.nixlore.dev>
References: <369330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369330/commits/6233b058d8031497a6d3935424900092f6ee6fd8
X-GitHub-Login: pks-t
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These are both equivalent to one another, and we're about to convert the
IOPty package to become an alias of IOTty. It follows that the IOPty
package will only be available when `conf.allowAliases = true`.
---
 pkgs/by-name/co/cope/package.nix | 2 +-
 pkgs/by-name/re/rex/package.nix  | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/co/cope/package.nix b/pkgs/by-name/co/cope/package.nix
index d1aed0b02c5b..4d556f53c0d7 100644
--- a/pkgs/by-name/co/cope/package.nix
+++ b/pkgs/by-name/co/cope/package.nix
@@ -19,7 +19,7 @@ perlPackages.buildPerlPackage {
   buildInputs = with perlPackages; [
     EnvPath
     FileShareDir
-    IOPty
+    IOTty
     IOStty
     ListMoreUtils
     RegexpCommon
diff --git a/pkgs/by-name/re/rex/package.nix b/pkgs/by-name/re/rex/package.nix
index 881a30c23f1b..d33789e9f37a 100644
--- a/pkgs/by-name/re/rex/package.nix
+++ b/pkgs/by-name/re/rex/package.nix
@@ -70,7 +70,7 @@ perlPackages.buildPerlPackage rec {
     FileLibMagic
     HashMerge
     HTTPMessage
-    IOPty
+    IOTty
     IOString
     JSONMaybeXS
     LWP
