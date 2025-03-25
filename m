From: "Matt Sturgeon" <matt@sturgeon.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins: simplify auto-non-generated using `lib.pipe`
Date: Tue, 25 Mar 2025 17:49:23 +0000
Message-ID: <393152.patch.72a11168125c@nixpkgs.nixlore.dev>
In-Reply-To: <393152@nixpkgs.nixlore.dev>
References: <393152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393152/commits/72a11168125cf54a03f44fe03c79f7f1ab9a09c6
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/plugins/default.nix | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/default.nix b/pkgs/applications/editors/vim/plugins/default.nix
index 89bd49f36cc0..729129901315 100644
--- a/pkgs/applications/editors/vim/plugins/default.nix
+++ b/pkgs/applications/editors/vim/plugins/default.nix
@@ -33,9 +33,15 @@ let
 
   nonGeneratedPlugins =
     self: super:
-    lib.mapAttrs (name: _: callPackage (./non-generated + "/${name}") { }) (
-      lib.filterAttrs (name: type: type == "directory") (builtins.readDir ./non-generated)
-    );
+    let
+      root = ./non-generated;
+      call = name: callPackage (root + "/${name}") { };
+    in
+    lib.pipe root [
+      builtins.readDir
+      (lib.filterAttrs (_: type: type == "directory"))
+      (builtins.mapAttrs (name: _: call name))
+    ];
 
   plugins = callPackage ./generated.nix {
     inherit buildVimPlugin;
