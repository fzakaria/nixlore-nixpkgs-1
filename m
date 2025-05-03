From: =?utf-8?b?TWFyY28gIkNhcHlwYXJhIiBLw7ZwY2tl?= <hello@capypara.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] jetbrains: remove obsolete file
Date: Sat, 03 May 2025 19:55:17 +0000
Message-ID: <403994.patch.b9b40bcd13ce@nixpkgs.nixlore.dev>
In-Reply-To: <403994@nixpkgs.nixlore.dev>
References: <403994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403994/commits/b9b40bcd13cecba78eaa41f742376b887ad5b4eb
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/jetbrains/plugins-available.nix | 41 ---------------------
 1 file changed, 41 deletions(-)
 delete mode 100644 nixos/tests/jetbrains/plugins-available.nix

diff --git a/nixos/tests/jetbrains/plugins-available.nix b/nixos/tests/jetbrains/plugins-available.nix
deleted file mode 100644
index 3b74ebae361c..000000000000
--- a/nixos/tests/jetbrains/plugins-available.nix
+++ /dev/null
@@ -1,41 +0,0 @@
-{ pkgs, ... }:
-
-# This test builds IDEA Community with some plugins and checks that they can be discovered by the IDE.
-let
-  idea = (
-    pkgs.jetbrains.plugins.addPlugins pkgs.jetbrains.idea-community-src [
-      # This is a "normal plugin", it's output must be linked into /idea-community/plugins.
-      "nixidea"
-      # This is a plugin where the output contains a single JAR file. This JAR file needs to be linked directly in /idea-community/plugins.
-      "wakatime"
-    ]
-  );
-in
-{
-  name = "jetbrains_build-ide-with-plugins";
-  meta.maintainers = pkgs.lib.teams.jetbrains.members;
-
-  nodes = {
-    server =
-      { config, pkgs, ... }:
-      {
-        environment.systemPackages = [
-          idea
-        ];
-      };
-  };
-
-  testScript =
-    { ... }:
-    ''
-      with subtest("ensure normal plugin is available"):
-          machine.succeed("find -L ${idea.out}/idea-community/plugins -type f -iname 'IdeaVIM-*.jar' | grep .")
-
-      with subtest("ensure single JAR file plugin is available"):
-          machine.succeed("""
-      PATH_TO_LINK=$(find ${idea.out}/idea-community/plugins -maxdepth 1 -type l -iname '*wakatime.jar' | grep .)
-      test -f $(readlink $PATH_TO_LINK)
-          """)
-    '';
-
-}
