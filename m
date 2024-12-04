From: "Wroclaw" <wroclaw223@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnomeExtensions.custom-command-list: patch hardcoded path to bash
Date: Wed, 04 Dec 2024 00:11:33 +0000
Message-ID: <361607.patch.3b473a492dde@nixpkgs.nixlore.dev>
In-Reply-To: <361607@nixpkgs.nixlore.dev>
References: <361607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361607/commits/3b473a492ddecc97864b6adaf9646c37e86df9fa
X-GitHub-Login: amozeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/gnome/extensions/extensionOverrides.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/desktops/gnome/extensions/extensionOverrides.nix b/pkgs/desktops/gnome/extensions/extensionOverrides.nix
index e45aa28bd526..41b8e54cea7c 100644
--- a/pkgs/desktops/gnome/extensions/extensionOverrides.nix
+++ b/pkgs/desktops/gnome/extensions/extensionOverrides.nix
@@ -1,4 +1,5 @@
 { lib
+, bash
 , ddcutil
 , easyeffects
 , gjs
@@ -166,4 +167,11 @@ super: lib.trivial.pipe super [
         --replace "GLib.build_filenamev([GLib.DIR_SEPARATOR_S, 'usr', 'share', 'touchegg', 'touchegg.conf'])" "'${touchegg}/share/touchegg/touchegg.conf'"
     '';
   }))
+
+  (patchExtension "custom-command-list@storageb.github.com" (old: {
+    postPatch = ''
+        substituteInPlace "extension.js" \
+          --replace-fail '"/bin/bash"' '"${bash}/bin/bash"'
+      '';
+  }))
 ]
