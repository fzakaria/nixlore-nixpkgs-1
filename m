From: "Hongbo" <hehongbo@mail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] collectd: bring back xencpu plugin
Date: Mon, 07 Oct 2024 18:29:27 +0000
Message-ID: <347148.patch.db265fbe01c1@nixpkgs.nixlore.dev>
In-Reply-To: <347148@nixpkgs.nixlore.dev>
References: <347148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347148/commits/db265fbe01c1486c7a57c312ea16eaba59a7461c
X-GitHub-Login: hehongbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Hongbo <hehongbo@mail.com>
---
 pkgs/tools/system/collectd/plugins.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/system/collectd/plugins.nix b/pkgs/tools/system/collectd/plugins.nix
index 44301c956d9e..1d2cc30b54eb 100644
--- a/pkgs/tools/system/collectd/plugins.nix
+++ b/pkgs/tools/system/collectd/plugins.nix
@@ -42,8 +42,8 @@
   varnish,
   xen,
   yajl,
-  # Defaults to `null` for all supported plugins (except xen, which is marked as
-  # insecure), otherwise a list of plugin names for a custom build
+  # Defaults to `null` for all supported plugins, otherwise a list of plugin
+  # names for a custom build
   enabledPlugins ? null,
   ...
 }:
@@ -195,7 +195,9 @@ let
   buildInputs =
     if enabledPlugins == null then
       builtins.concatMap pluginBuildInputs (
-        builtins.attrNames (builtins.removeAttrs plugins [ "xencpu" ])
+        builtins.attrNames (
+          builtins.removeAttrs plugins (lib.optional (!lib.meta.availableOn stdenv.hostPlatform xen) "xencpu")
+        )
       )
     else
       builtins.concatMap pluginBuildInputs enabledPlugins;
