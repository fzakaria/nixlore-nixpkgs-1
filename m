From: "make-42" <make-42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_packet:_0.4.0_=E2=86=92_0.5.1?=
Date: Fri, 13 Jun 2025 21:43:27 +0000
Message-ID: <416076.c2971776912@nixpkgs.nixlore.dev>
In-Reply-To: <416076@nixpkgs.nixlore.dev>
References: <416076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416076#issuecomment-2971776912
X-GitHub-Login: make-42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Interesting, I think I can just fix it on my end then, by having another directory to look for which is
> > ```
> > <meson dest dir>/share/locale
> > ```
>
> Actually no, I forgot that I had already thought of this and got rid of the idea, since for a Flatpak build, the meson `DEST_DIR` would be `/app` and so the locale dir will end up being `/app/share/locale` which is not a directory accessible from the extension since it's only valid within the sandbox.
>
> Not sure if the resulting path would be useful for a nixpkg though, you may try locally building with this patch and see if it works or not:
>
> ```diff
> diff --git a/data/resources/plugins/meson.build b/data/resources/plugins/meson.build
> index ac60edd..9e055b8 100644
> --- a/data/resources/plugins/meson.build
> +++ b/data/resources/plugins/meson.build
> @@ -1,6 +1,7 @@
>  plugins_conf = configuration_data()
>  plugins_conf.set('APP_ID', application_id)
>  plugins_conf.set('LOCALE_DOMAIN', gettext_package)
> +plugins_conf.set('LOCALE_DIR', localedir)
>  
>  configure_file(
>    input: 'packet_nautilus.py.in',
> diff --git a/data/resources/plugins/packet_nautilus.py.in b/data/resources/plugins/packet_nautilus.py.in
> index 9c5e71e..7288ee9 100755
> --- a/data/resources/plugins/packet_nautilus.py.in
> +++ b/data/resources/plugins/packet_nautilus.py.in
> @@ -23,7 +23,8 @@ def log(*vals: Any):
>  # TODO: Maybe have a separate gettext package for plugin scripts that gets
>  # copied over alongside the script. Seems more robust?
>  def init_i18n() -> gettext.NullTranslations | gettext.GNUTranslations:
> -    locale_dirs: List[Path | None] = [None]  # None for system default locale dir
> +    # `None` is for system default locale dir
> +    locale_dirs: List[Path | None] = [None, Path("@LOCALE_DIR@")]
>      (lang, enc) = locale.getlocale()
>  
>      flatpak_info = None
> ```
That patch yields the perfect result:
![image](https://github.com/user-attachments/assets/af23779e-98cf-4175-be01-4590a95111b0)

If applied upstream it would make it so we don't have to do some ugly substitution to get the locale path. That's awesome
