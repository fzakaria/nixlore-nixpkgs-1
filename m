From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gst_all_1.gst-plugins-good: restore support for dlopen libsoup on Darwin
Date: Sun, 09 Jun 2024 23:54:26 +0000
Message-ID: <317737.rc1632436018@nixpkgs.nixlore.dev>
In-Reply-To: <317737.patch.bdc870b17ac2@nixpkgs.nixlore.dev>
References: <317737@nixpkgs.nixlore.dev> <317737.patch.bdc870b17ac2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317737#discussion_r1632436018
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/glib/gmodule-rtld_local.patch b/pkgs/development/libraries/glib/gmodule-rtld_local.patch
> @@ -0,0 +1,13 @@
> [...]
> +--- a/gmodule/gmodule-dl.c
> ++++ b/gmodule/gmodule-dl.c
> +@@ -136,7 +136,7 @@ _g_module_open (const gchar *file_name,
> +   
> +   lock_dlerror ();
> +   handle = dlopen (file_name,
> +-		   (bind_local ? 0 : RTLD_GLOBAL) | (bind_lazy ? RTLD_LAZY : RTLD_NOW));
> ++		   (bind_local ? RTLD_LOCAL : RTLD_GLOBAL) | (bind_lazy ? RTLD_LAZY : RTLD_NOW));

This should really be upstreamed. Looks okay to me at a glance but I am not confident about possible effects.
