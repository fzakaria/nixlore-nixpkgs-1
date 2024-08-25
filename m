From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/stirling-pdf: make calibre dependency optional based on config
Date: Sun, 25 Aug 2024 22:07:08 +0000
Message-ID: <337060.rc1730438927@nixpkgs.nixlore.dev>
In-Reply-To: <337060.patch.b94de95f9d82@nixpkgs.nixlore.dev>
References: <337060@nixpkgs.nixlore.dev> <337060.patch.b94de95f9d82@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337060#discussion_r1730438927
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/stirling-pdf.nix b/nixos/modules/services/web-apps/stirling-pdf.nix
> @@ -47,18 +47,20 @@ in
> [...]
> +          poppler_utils
> +          unoconv
> +          opencv
> +          pngquant
> +          tesseract
> +          python3Packages.weasyprint
> +        ]
> +        ++ (lib.optional (cfg.environment.INSTALL_BOOK_AND_ADVANCED_HTML_OPS or "false" == "true") calibre);

```suggestion
        ++ lib.optional (cfg.environment.INSTALL_BOOK_AND_ADVANCED_HTML_OPS or "false" == "true") calibre;
```
