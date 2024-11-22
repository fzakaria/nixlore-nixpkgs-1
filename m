From: "Tomodachi94" <tomodachi94@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] ant: add passthru.home
Date: Fri, 22 Nov 2024 17:27:31 +0000
Message-ID: <358204.patch.4b04ca42d415@nixpkgs.nixlore.dev>
In-Reply-To: <358204@nixpkgs.nixlore.dev>
References: <358204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358204/commits/4b04ca42d4150283c60cb5ea8d0da56d1ce6cc06
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Makes modifying the ant_home location easier
by centralizing the value.
---
 pkgs/by-name/an/ant/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/an/ant/package.nix b/pkgs/by-name/an/ant/package.nix
index bedaa9b13949..1209746f7a78 100644
--- a/pkgs/by-name/an/ant/package.nix
+++ b/pkgs/by-name/an/ant/package.nix
@@ -85,6 +85,7 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   passthru = {
+    home = "${finalAttrs.finalPackage}/lib/ant";
     updateScript = gitUpdater {
       rev-prefix = "rel/";
       url = "https://gitbox.apache.org/repos/asf/ant";
