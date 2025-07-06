From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Fix build with gcc-15 for some core software
Date: Sun, 06 Jul 2025 11:05:01 +0000
Message-ID: <421115.rc2188164694@nixpkgs.nixlore.dev>
In-Reply-To: <421115.patch.b57280ab08f2@nixpkgs.nixlore.dev>
References: <421115@nixpkgs.nixlore.dev> <421115.patch.b57280ab08f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421115#discussion_r2188164694
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pk/pkg-config-unwrapped/gcc-15.patch b/pkgs/by-name/pk/pkg-config-unwrapped/gcc-15.patch
> @@ -0,0 +1,35 @@
> [...]
> +             case G_OPTION_ARG_NONE:
> +-              *(gboolean *)change->arg_data = change->prev.bool;
> ++              *(gboolean *)change->arg_data = change->prev.bool_value;
> +               break;
> +             case G_OPTION_ARG_INT:
> +               *(gint *)change->arg_data = change->prev.integer;
> +--
> +2.47.2

Is there a plan to upstream this?

There seem to be others with a very similar patch fwiw: https://patchwork.yoctoproject.org/project/oe-core/patch/20250426134153.2801555-1-martin.jansa@gmail.com/
