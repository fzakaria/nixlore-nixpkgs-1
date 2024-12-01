From: "Matt Moriarity" <matt@mattmoriarity.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 083/100] opentofu: fix mkProvider
Date: Sun, 01 Dec 2024 18:36:39 +0000
Message-ID: <360831.patch.f8d3b9a5cd1f@nixpkgs.nixlore.dev>
In-Reply-To: <360831@nixpkgs.nixlore.dev>
References: <360831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360831/commits/f8d3b9a5cd1fd6fc039670cae5f30efde335d1a9
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opentofu/package.nix | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/op/opentofu/package.nix b/pkgs/by-name/op/opentofu/package.nix
index 03bb24119123..7f4d6e22c01b 100644
--- a/pkgs/by-name/op/opentofu/package.nix
+++ b/pkgs/by-name/op/opentofu/package.nix
@@ -103,12 +103,15 @@ let
     lib.mapAttrs
       (
         _: provider:
-        # use opentofu plugin registry over terraform's
-        provider.override (oldArgs: {
-          provider-source-address = lib.replaceStrings [ "https://registry.terraform.io/providers" ] [
-            "registry.opentofu.org"
-          ] oldArgs.homepage;
-        })
+        if provider ? override then
+          # use opentofu plugin registry over terraform's
+          provider.override (oldArgs: {
+            provider-source-address = lib.replaceStrings [ "https://registry.terraform.io/providers" ] [
+              "registry.opentofu.org"
+            ] oldArgs.homepage;
+          })
+        else
+          provider
       )
       (
         removeAttrs terraform-providers [
