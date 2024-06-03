From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 032/100] discourse: build discourseAllPlugins in passthru.tests.
Date: Mon, 03 Jun 2024 13:23:17 +0000
Message-ID: <316910.patch.55ee801174d7@nixpkgs.nixlore.dev>
In-Reply-To: <316910@nixpkgs.nixlore.dev>
References: <316910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316910/commits/55ee801174d764cd7a6194db5e006d3523089395
X-GitHub-Login: rutrum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Useful to reveal failing plugin builds.

(cherry picked from commit 898d023384720831c0adff6de9b0a24c3660da16)
---
 pkgs/servers/web-apps/discourse/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/servers/web-apps/discourse/default.nix b/pkgs/servers/web-apps/discourse/default.nix
index 55a25231d76b..79d7d096f668 100644
--- a/pkgs/servers/web-apps/discourse/default.nix
+++ b/pkgs/servers/web-apps/discourse/default.nix
@@ -409,6 +409,9 @@ let
 
     passthru = {
       inherit rubyEnv runtimeEnv runtimeDeps rake mkDiscoursePlugin assets;
+      inherit (pkgs)
+        discourseAllPlugins
+      ;
       enabledPlugins = plugins;
       plugins = callPackage ./plugins/all-plugins.nix { inherit mkDiscoursePlugin; };
       ruby = rubyEnv.wrappedRuby;
