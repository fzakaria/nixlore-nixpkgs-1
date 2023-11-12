From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/flatpak: pass system icons and fonts
Date: Sun, 12 Nov 2023 11:07:05 +0000
Message-ID: <262462.rc1390385272@nixpkgs.nixlore.dev>
In-Reply-To: <262462.patch.b333f2676c96@nixpkgs.nixlore.dev>
References: <262462@nixpkgs.nixlore.dev> <262462.patch.b333f2676c96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262462#discussion_r1390385272
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/flatpak/fix-fonts-icons.patch b/pkgs/development/libraries/flatpak/fix-fonts-icons.patch
> @@ -0,0 +1,92 @@
> [...]
> ++      else
> ++        {
> ++          g_free(path);
> ++        }
> ++    }
> ++  else if (g_file_test (source_path, G_FILE_TEST_IS_DIR))
> ++    {
> ++      GDir *dir = g_dir_open(source_path, 0, NULL);

This should be freed. You can have it done [automatically](https://github.com/GNOME/glib/blob/4144341e7a8a86c5eb980a0093e35c7606b9bff5/glib/glib-autocleanups.h#L55) with:

```suggestion
+      g_autoptr(GDir) dir = g_dir_open(source_path, 0, NULL);
```
