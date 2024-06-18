From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/paperless: override enabled tesseract languages with the in paperless configured ones
Date: Tue, 18 Jun 2024 13:32:01 +0000
Message-ID: <303388.rc1644475838@nixpkgs.nixlore.dev>
In-Reply-To: <303388.rc1644466324@nixpkgs.nixlore.dev>
References: <303388@nixpkgs.nixlore.dev> <303388.rc1644466324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303388#discussion_r1644475838
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/paperless.nix b/nixos/modules/services/misc/paperless.nix
> @@ -200,7 +199,17 @@ in
> [...]
> +          # always enable detection modules
> +          enableLanguages = if cfg.settings ? PAPERLESS_OCR_LANGUAGE then
> +            [ "equ" "osd" ]
> +              ++ lib.splitString "+" cfg.settings.PAPERLESS_OCR_LANGUAGE
> +          else null;
> +        };
> +      };
> +    };

What should then be used instead? When I last looked at this, it wasn't easily possible to do an override in the package for the python package set and here.

The size of the tesseract languagepack is rather big (IIRC close to 1GB) so I think it is worthwhile to keep this.
