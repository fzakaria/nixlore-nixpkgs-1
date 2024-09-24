From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add unrar license and use
Date: Tue, 24 Sep 2024 13:46:24 +0000
Message-ID: <341115.rc1773390362@nixpkgs.nixlore.dev>
In-Reply-To: <341115.patch.1009145c3037@nixpkgs.nixlore.dev>
References: <341115@nixpkgs.nixlore.dev> <341115.patch.1009145c3037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341115#discussion_r1773390362
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/calibre/default.nix b/pkgs/applications/misc/calibre/default.nix
> @@ -219,9 +219,9 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      '';
>      changelog = "https://github.com/kovidgoyal/calibre/releases/tag/v${finalAttrs.version}";
> -    license = if unrarSupport
> -              then lib.licenses.unfreeRedistributable
> -              else lib.licenses.gpl3Plus;
> +    license = [ lib.licenses.gpl3Plus ]
> +      # the extra unfree is because gpl license cannot legally be combined with unfree licenses
> +      ++ lib.optionals unrarSupport [ lib.licenses.unrar lib.licenses.unfree];

```suggestion
      ++ lib.optionals unrarSupport [ lib.licenses.unrar lib.licenses.unfree ];
```
