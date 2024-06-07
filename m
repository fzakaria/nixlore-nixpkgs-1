From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gst_all_1.gst-plugins-good: restore support for dlopen libsoup on Darwin
Date: Fri, 07 Jun 2024 02:37:18 +0000
Message-ID: <317737.rc1630554454@nixpkgs.nixlore.dev>
In-Reply-To: <317737.patch.f806d30ae28a@nixpkgs.nixlore.dev>
References: <317737@nixpkgs.nixlore.dev> <317737.patch.f806d30ae28a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317737#discussion_r1630554454
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gstreamer/good/souploader.diff b/pkgs/development/libraries/gstreamer/good/souploader.diff
> @@ -1,13 +1,164 @@
> [...]
> +   if libsoup3_dep.found()
> +     soup_link_deps += libsoup3_dep
> +     soup_link_args += '-DLINK_SOUP=3'
> +@@ -60,29 +60,19 @@ soup_library_kwargs = {
> + soup_library_deps = [gst_dep, gstbase_dep, gsttag_dep, gmodule_dep, gio_dep, libdl_dep]
> + soup_library_c_args = gst_plugins_good_args
> + 
> +-if host_system != 'linux'

```suggestion
-if false
```
would make the diff smaller
