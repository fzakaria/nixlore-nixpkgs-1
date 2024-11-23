From: "Vincent Bernat" <vincent@bernat.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] caddy: avoid use of builtins and prefer lib
Date: Sat, 23 Nov 2024 23:26:07 +0000
Message-ID: <358586.patch.e57d6626fa29@nixpkgs.nixlore.dev>
In-Reply-To: <358586@nixpkgs.nixlore.dev>
References: <358586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358586/commits/e57d6626fa29e4efed26d0fc0052c45c1fcbaab6
X-GitHub-Login: vincentbernat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is no `lib.hashString`, so keep using `builtins` for this one.
---
 pkgs/by-name/ca/caddy/plugins.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ca/caddy/plugins.nix b/pkgs/by-name/ca/caddy/plugins.nix
index be2e2230be85..790c1180be67 100644
--- a/pkgs/by-name/ca/caddy/plugins.nix
+++ b/pkgs/by-name/ca/caddy/plugins.nix
@@ -12,14 +12,14 @@
   hash ? lib.fakeHash,
 }:
 let
-  pluginsSorted = builtins.sort builtins.lessThan plugins;
+  pluginsSorted = lib.sort lib.lessThan plugins;
   pluginsList = lib.concatMapStrings (plugin: "${plugin}-") pluginsSorted;
   pluginsHash = builtins.hashString "md5" pluginsList;
-  pluginsWithoutVersion = builtins.filter (p: !lib.hasInfix "@" p) pluginsSorted;
+  pluginsWithoutVersion = lib.filter (p: !lib.hasInfix "@" p) pluginsSorted;
 in
 assert lib.assertMsg (
-  builtins.length pluginsWithoutVersion == 0
-) "All plugins should have a version (eg ${builtins.elemAt pluginsWithoutVersion 0}@x.y.z)!";
+  lib.length pluginsWithoutVersion == 0
+) "All plugins should have a version (eg ${lib.elemAt pluginsWithoutVersion 0}@x.y.z)!";
 caddy.overrideAttrs (
   finalAttrs: prevAttrs: {
     vendorHash = null;
