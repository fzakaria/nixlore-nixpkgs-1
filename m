From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] discourse: build discourseAllPlugins in passthru.tests.
Date: Mon, 27 May 2024 18:54:59 +0000
Message-ID: <315162.patch.898d02338472@nixpkgs.nixlore.dev>
In-Reply-To: <315162@nixpkgs.nixlore.dev>
References: <315162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315162/commits/898d023384720831c0adff6de9b0a24c3660da16
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Useful to reveal failing plugin builds.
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
