From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/flatpak: pass system icons and fonts
Date: Sun, 12 Nov 2023 11:08:32 +0000
Message-ID: <262462.rc1390385423@nixpkgs.nixlore.dev>
In-Reply-To: <262462.patch.b333f2676c96@nixpkgs.nixlore.dev>
References: <262462@nixpkgs.nixlore.dev> <262462.patch.b333f2676c96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262462#discussion_r1390385423
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/flatpak/fix-fonts-icons.patch b/pkgs/development/libraries/flatpak/fix-fonts-icons.patch
> @@ -0,0 +1,92 @@
> [...]
> ++    {
> ++      GDir *dir = g_dir_open(source_path, 0, NULL);
> ++      const gchar *file_name;
> ++      while ((file_name = g_dir_read_name(dir)))
> ++        {
> ++          gchar *path = g_strconcat(source_path, "/", file_name, NULL);
> ++          get_nix_closure (closure, path);
> ++          g_free(path);

Similarly, this can be simplified, also you can use [`g_build_filename`](https://docs.gtk.org/glib/func.build_filename.html):

```suggestion
+          g_autofree gchar *path = g_build_filename (source_path, file_name, NULL);
+          get_nix_closure (closure, path);
```
