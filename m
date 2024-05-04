From: "Olli Helenius" <liff@iki.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] jetbrains.plugins: allow non-bundled plugins to be discovered
Date: Sat, 04 May 2024 09:44:49 +0000
Message-ID: <309011.patch.3043c09398c6@nixpkgs.nixlore.dev>
In-Reply-To: <309011@nixpkgs.nixlore.dev>
References: <309011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309011/commits/3043c09398c6f480045b7c424beecf26c26e9129
X-GitHub-Login: liff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In recent JetBrains releases, a `plugin-classpath.txt` made its
appearance. That file seems to be a cache of some kind that the IDEs
use to discover which plugins are bundled with an IDE release.

If that file is removed, there seems to be a fallback mechanism that
instead goes through the list of subdirectories in `plugins`. That
works rather better for us, as we don’t know how to generate a
`plugin-classpath.txt`.
---
 pkgs/applications/editors/jetbrains/plugins/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/editors/jetbrains/plugins/default.nix b/pkgs/applications/editors/jetbrains/plugins/default.nix
index 40c7fdbc1853..a8901c6cb016 100644
--- a/pkgs/applications/editors/jetbrains/plugins/default.nix
+++ b/pkgs/applications/editors/jetbrains/plugins/default.nix
@@ -104,6 +104,7 @@ rec {
         ''
           cp -r ${ide} $out
           chmod +w -R $out
+          rm -f $out/${meta.mainProgram}/plugins/plugin-classpath.txt
           IFS=' ' read -ra pluginArray <<< "$newPlugins"
           for plugin in "''${pluginArray[@]}"
           do
