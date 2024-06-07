From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gst_all_1.gst-plugins-good: restore support for dlopen libsoup on Darwin
Date: Fri, 07 Jun 2024 02:32:51 +0000
Message-ID: <317737.rc1630551491@nixpkgs.nixlore.dev>
In-Reply-To: <317737.patch.f806d30ae28a@nixpkgs.nixlore.dev>
References: <317737@nixpkgs.nixlore.dev> <317737.patch.f806d30ae28a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317737#discussion_r1630551491
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gstreamer/good/souploader.diff b/pkgs/development/libraries/gstreamer/good/souploader.diff
> @@ -1,13 +1,164 @@
> [...]
> +   if soup_ver_opt in ['auto', '3']
> +     libsoup3_dep = dependency('libsoup-3.0', allow_fallback: true,
> +                               required: soup_ver_opt == '3' and soup_opt.enabled())
> +@@ -120,27 +120,18 @@ adaptive_deps = [gmodule_dep, gst_dep, gsttag_dep, gstnet_dep, gstbase_dep, gstp
> + adaptive_args = [gst_plugins_good_args, soup_loader_args, hls_cargs,
> +     '-DGST_ISOFF_API=G_GNUC_INTERNAL']
> + 
> +-if host_system != 'linux'

```suggestion
-if false
```
would make the diff smaller
