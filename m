From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 018/100] discourse: build discourseAllPlugins in passthru.tests.
Date: Mon, 27 May 2024 11:29:11 +0000
Message-ID: <315062.patch.94f5026e9c71@nixpkgs.nixlore.dev>
In-Reply-To: <315062@nixpkgs.nixlore.dev>
References: <315062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315062/commits/94f5026e9c71017b2b075890e4f5e2d621ecbaa6
X-GitHub-Login: mradalbert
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
