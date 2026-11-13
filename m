From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lazylibrarian: init at 0-unstable-2025-07-08
Date: Fri, 13 Nov 2026 16:27:08 +0000
Message-ID: <423722.rc4565882176@nixpkgs.nixlore.dev>
In-Reply-To: <423722.patch.45e594186aae@nixpkgs.nixlore.dev>
References: <423722@nixpkgs.nixlore.dev> <423722.patch.45e594186aae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423722#discussion_r4565882176
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/lazylibrarian/package.nix b/pkgs/by-name/la/lazylibrarian/package.nix
> @@ -0,0 +1,141 @@
> [...]
> +  );
> +
> +  runtimePath =
> +    lib.optionals calibreSupport [ calibre ] ++ lib.optionals ffmpegSupport [ ffmpeg-headless ];
> +in
> +# Upstream ships a source tree run as `python LazyLibrarian.py`, which finds
> +# its templates and images next to itself, rather than an installable package.
> +# It is copied to share/lazylibrarian and wrapped with a Python environment.

That comment either goes to where that code for this workaround is or we delete it entirely.
