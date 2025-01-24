From: "Carl Andersson" <git@lillecarl.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] OpenTofu: sanity check withPlugins override
Date: Fri, 24 Jan 2025 00:13:08 +0000
Message-ID: <376262.patch.e180f1b08f6b@nixpkgs.nixlore.dev>
In-Reply-To: <376262@nixpkgs.nixlore.dev>
References: <376262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376262/commits/e180f1b08f6bce034fd16c562c01280ad497012c
X-GitHub-Login: Lillecarl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Make sure homepage exists before using it to override provider-source-address.
---
 pkgs/by-name/op/opentofu/package.nix | 24 +++++++++++++++---------
 1 file changed, 15 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/op/opentofu/package.nix b/pkgs/by-name/op/opentofu/package.nix
index 29f009ac5624..85d9952b8c52 100644
--- a/pkgs/by-name/op/opentofu/package.nix
+++ b/pkgs/by-name/op/opentofu/package.nix
@@ -112,15 +112,21 @@ let
         provider:
         if provider ? override then
           # use opentofu plugin registry over terraform's
-          provider.override (oldArgs: {
-            provider-source-address =
-              lib.replaceStrings
-                [ "https://registry.terraform.io/providers" ]
-                [
-                  "registry.opentofu.org"
-                ]
-                oldArgs.homepage;
-          })
+          provider.override (
+            oldArgs:
+            if (builtins.hasAttr "homepage" oldArgs) then
+              {
+                provider-source-address =
+                  lib.replaceStrings
+                    [ "https://registry.terraform.io/providers" ]
+                    [
+                      "registry.opentofu.org"
+                    ]
+                    oldArgs.homepage;
+              }
+            else
+              { }
+          )
         else
           provider
       ) (plugins package.plugins);
