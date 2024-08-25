From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/stirling-pdf: init module
Date: Sun, 25 Aug 2024 09:14:34 +0000
Message-ID: <330046.rc1730291898@nixpkgs.nixlore.dev>
In-Reply-To: <330046.rc1703151912@nixpkgs.nixlore.dev>
References: <330046@nixpkgs.nixlore.dev> <330046.rc1703151912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330046#discussion_r1730291898
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/stirling-pdf.nix b/nixos/modules/services/web-apps/stirling-pdf.nix
> @@ -0,0 +1,110 @@
> [...]
> +        poppler_utils
> +        unoconv
> +        opencv
> +        pngquant
> +        tesseract
> +        python3Packages.weasyprint
> +        calibre
> +      ];

Just a note about patching the source of java programs:
`.jar` files are compressed, so references to `/nix/store/*` get forgotten, needing some workarounds (e.g. putting the dependencies' paths into comments in the main bash script).

Using `makeWrapper` with `--prefix PATH` can help usually with that.

We could, like mentioned above, wrap the package itself with these extra dependencies, instead of relying of the user/service to install them. Not sure which is better.
