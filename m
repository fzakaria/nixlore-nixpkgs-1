From: "Honnip" <me@honnip.page>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gnomeExtensions.todotxt: fix importing clutter
Date: Mon, 21 Oct 2024 06:08:35 +0000
Message-ID: <350152.patch.baa64fd7e3ae@nixpkgs.nixlore.dev>
In-Reply-To: <350152@nixpkgs.nixlore.dev>
References: <350152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350152/commits/baa64fd7e3ae5e04e4a05cd1d1476201578c7e84
X-GitHub-Login: honnip
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/gnome/extensions/extensionOverrides.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/desktops/gnome/extensions/extensionOverrides.nix b/pkgs/desktops/gnome/extensions/extensionOverrides.nix
index 5da26969bf3e..10040ca9d216 100644
--- a/pkgs/desktops/gnome/extensions/extensionOverrides.nix
+++ b/pkgs/desktops/gnome/extensions/extensionOverrides.nix
@@ -168,4 +168,13 @@ super: lib.trivial.pipe super [
         --replace "GLib.build_filenamev([GLib.DIR_SEPARATOR_S, 'usr', 'share', 'touchegg', 'touchegg.conf'])" "'${touchegg}/share/touchegg/touchegg.conf'"
     '';
   }))
+
+  (patchExtension "todo.txt@bart.libert.gmail.com" (old: {
+    postPatch = ''
+      for js in libs/*.js; do
+        substituteInPlace $js \
+          --replace-quiet "import Clutter from 'gi://Clutter'" "imports.gi.GIRepository.Repository.prepend_search_path('${mutter.passthru.libdir}'); const Clutter = (await import('gi://Clutter')).default"
+      done
+    '';
+  }))
 ]
