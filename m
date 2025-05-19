From: "Tom van Dijk" <18gatenmaker6@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] vimPlugins: deprecate `luaPackagePlugins`
Date: Mon, 19 May 2025 12:20:23 +0000
Message-ID: <408700.patch.6bfe09d02d6b@nixpkgs.nixlore.dev>
In-Reply-To: <408700@nixpkgs.nixlore.dev>
References: <408700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408700/commits/6bfe09d02d6bb0bcfde3deea3d4737401b23c7b7
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/plugins/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/applications/editors/vim/plugins/default.nix b/pkgs/applications/editors/vim/plugins/default.nix
index eb0a1eabaeb5..3716ac72ae14 100644
--- a/pkgs/applications/editors/vim/plugins/default.nix
+++ b/pkgs/applications/editors/vim/plugins/default.nix
@@ -62,6 +62,9 @@ let
   aliases = if config.allowAliases then (import ./aliases.nix lib) else final: prev: { };
 in
 lib.pipe initialPackages [
+  # deprecated, but added first so it can be overriden by normal `plugins`
+  # see https://github.com/NixOS/nixpkgs/issues/407318
+  (extends luaPackagePlugins)
   (extends plugins)
   (extends cocPlugins)
   (extends nodePackagePlugins)
