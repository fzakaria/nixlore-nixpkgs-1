From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/flatpak: pass system icons and fonts
Date: Sun, 12 Nov 2023 11:17:34 +0000
Message-ID: <262462.rc1390387031@nixpkgs.nixlore.dev>
In-Reply-To: <262462.patch.b333f2676c96@nixpkgs.nixlore.dev>
References: <262462@nixpkgs.nixlore.dev> <262462.patch.b333f2676c96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262462#discussion_r1390387031
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/flatpak/fix-fonts-icons.patch b/pkgs/development/libraries/flatpak/fix-fonts-icons.patch
> @@ -0,0 +1,92 @@
> [...]
> ++        {
> ++          *strchr(path + strlen("/nix/store/"), '/') = 0;
> ++          g_hash_table_add(closure, path);
> ++        }
> ++      else
> ++        {
> ++          g_free(path);
> ++        }

Another place where automatic memory management can simplify the code a bit, combined with [`g_steal_pointer`](https://docs.gtk.org/glib/func.steal_pointer.html):

```suggestion
+      g_autofree gchar *path = g_malloc(PATH_MAX);
+      realpath(source_path, path);
+      if (g_str_has_prefix(path, "/nix/store/"))
+        {
+          *strchr(path + strlen("/nix/store/"), '/') = 0;
+          g_hash_table_add(closure, g_steal_pointer (&path));
+        }
```
