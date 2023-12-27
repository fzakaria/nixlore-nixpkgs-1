From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mate.mate-control-center: Fix missing schema in nixosTests.mate
Date: Wed, 27 Dec 2023 15:07:35 +0000
Message-ID: <277127.patch.bf4be3573dcf@nixpkgs.nixlore.dev>
In-Reply-To: <277127@nixpkgs.nixlore.dev>
References: <277127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277127/commits/bf4be3573dcf33e56e4dfaa714b7953f4cb5b2cb
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is introduced in generate_categories -> matemenu_tree_constructor ->
org.mate.panel. Unfortunately we cannot hardcode gsettings in mate-menus
because this will introduce circular dependency.

https://bugs.archlinux.org/task/72603
---
 pkgs/desktops/mate/mate-control-center/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/desktops/mate/mate-control-center/default.nix b/pkgs/desktops/mate/mate-control-center/default.nix
index 5eb6df4f4453..8e2e3ea621c2 100644
--- a/pkgs/desktops/mate/mate-control-center/default.nix
+++ b/pkgs/desktops/mate/mate-control-center/default.nix
@@ -52,6 +52,7 @@ stdenv.mkDerivation rec {
     mate.mate-desktop
     mate.libmatekbd
     mate.mate-menus
+    mate.mate-panel # for org.mate.panel schema, see m-c-c#678
     mate.marco
     mate.mate-settings-daemon
   ];
