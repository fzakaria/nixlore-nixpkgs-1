From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gnomeExtensions: include extensions for GNOME 48
Date: Fri, 09 May 2025 16:19:30 +0000
Message-ID: <405612.c2867142995@nixpkgs.nixlore.dev>
In-Reply-To: <405612@nixpkgs.nixlore.dev>
References: <405612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405612#issuecomment-2867142995
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, we should probably sort the collisions by `pname` so that entries in `collisions.json` do not jump when an attrset with earlier sorted conflicting extension is unmerged.

```diff
--- a/pkgs/desktops/gnome/extensions/update-extensions.py
+++ b/pkgs/desktops/gnome/extensions/update-extensions.py
@@ -351,7 +351,7 @@ def find_collisions(
                 package_name_registry.setdefault(pname, set()).add(uuid)
     return {
         pname: sorted(uuids)
-        for pname, uuids in package_name_registry.items()
+        for pname, uuids in sorted(package_name_registry.items(), key=itemgetter(0))
         if len(uuids) > 1
     }
 
```
