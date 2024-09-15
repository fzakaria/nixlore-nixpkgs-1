From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add unrar license and use
Date: Sun, 15 Sep 2024 11:54:23 +0000
Message-ID: <341115.rc1760030962@nixpkgs.nixlore.dev>
In-Reply-To: <341115.rc1754370617@nixpkgs.nixlore.dev>
References: <341115@nixpkgs.nixlore.dev> <341115.rc1754370617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341115#discussion_r1760030962
X-GitHub-Login: SuperSandro2000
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

Like this?

```suggestion
      # the extra unfree is because gpl license cannot legally be combined with unfree licenses
      ++ lib.optionals unrarSupport [ lib.licenses.unrar lib.licenses.unfree];
```
