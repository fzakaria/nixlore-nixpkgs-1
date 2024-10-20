From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] gnomeExtensions.gtk4-desktop-icons-ng-ding: fix substituteAll usage
Date: Sun, 20 Oct 2024 15:34:01 +0000
Message-ID: <350039.patch.c46a2c35ab34@nixpkgs.nixlore.dev>
In-Reply-To: <350039@nixpkgs.nixlore.dev>
References: <350039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350039/commits/c46a2c35ab346bdb9015b780a77229b972d7a841
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/gnome/extensions/extensionOverrides.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/desktops/gnome/extensions/extensionOverrides.nix b/pkgs/desktops/gnome/extensions/extensionOverrides.nix
index ca96a3831325..e45aa28bd526 100644
--- a/pkgs/desktops/gnome/extensions/extensionOverrides.nix
+++ b/pkgs/desktops/gnome/extensions/extensionOverrides.nix
@@ -103,7 +103,7 @@ super: lib.trivial.pipe super [
     nativeBuildInputs = [ wrapGAppsHook3 ];
     patches = [
       (substituteAll {
-        inherit gjs util-linux xdg-utils;
+        inherit gjs;
         util_linux = util-linux;
         xdg_utils = xdg-utils;
         src = ./extensionOverridesPatches/gtk4-ding_at_smedius.gitlab.com.patch;
