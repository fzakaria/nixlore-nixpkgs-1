From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add unrar license and use
Date: Wed, 11 Sep 2024 12:38:28 +0000
Message-ID: <341115.rc1754370617@nixpkgs.nixlore.dev>
In-Reply-To: <341115.patch.1009145c3037@nixpkgs.nixlore.dev>
References: <341115@nixpkgs.nixlore.dev> <341115.patch.1009145c3037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341115#discussion_r1754370617
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/calibre/default.nix b/pkgs/applications/misc/calibre/default.nix
> @@ -196,9 +196,8 @@ stdenv.mkDerivation (finalAttrs: {
>        free and open source and great for both casual users and computer experts.
>      '';
>      changelog = "https://github.com/kovidgoyal/calibre/releases/tag/v${finalAttrs.version}";
> -    license = if unrarSupport
> -              then lib.licenses.unrar
> -              else lib.licenses.gpl3Plus;
> +    license = [ lib.licenses.gpl3Plus ]
> +      ++ lib.optional unrarSupport lib.licenses.unrar;

Note that even though `unrar` should probably be `redistributable = true;`, this should be `[ lib.licenses.unrar lib.licenses.unfree ]` because GPL-3.0-or-later and the UnRAR licence are incompatible and cannot be legally combined or redistributed together.
