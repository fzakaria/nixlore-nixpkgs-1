From: "Honnip" <me@honnip.page>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/14] gnomeExtensions/update: Sort colliding UUIDs
Date: Fri, 02 May 2025 10:01:39 +0000
Message-ID: <403591.patch.13e52491df90@nixpkgs.nixlore.dev>
In-Reply-To: <403591@nixpkgs.nixlore.dev>
References: <403591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403591/commits/13e52491df90e40271f5b8e10d9acdf41d729820
X-GitHub-Login: honnip
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unlike `dict`, whose items are guaranteed to follow the insertion order since Python 3.7:
https://docs.python.org/3.13/library/stdtypes.html#mapping-types-dict
Set has no such guarantees:
https://docs.python.org/3.13/library/stdtypes.html#set-types-set-frozenset

Let’s sort the UUIDs to ensure consistent order.
---
 pkgs/desktops/gnome/extensions/update-extensions.py | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/desktops/gnome/extensions/update-extensions.py b/pkgs/desktops/gnome/extensions/update-extensions.py
index 29139723c8d4..ef60f36812ec 100755
--- a/pkgs/desktops/gnome/extensions/update-extensions.py
+++ b/pkgs/desktops/gnome/extensions/update-extensions.py
@@ -336,7 +336,7 @@ def find_collisions(
             if shell_version in extension["shell_version_map"]:
                 package_name_registry.setdefault(pname, set()).add(uuid)
     return {
-        pname: list(uuids)
+        pname: sorted(uuids)
         for pname, uuids in package_name_registry.items()
         if len(uuids) > 1
     }
