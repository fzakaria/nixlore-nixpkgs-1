From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/stirling-pdf: init module
Date: Thu, 22 Aug 2024 21:54:36 +0000
Message-ID: <330046.rc1727965938@nixpkgs.nixlore.dev>
In-Reply-To: <330046.rc1703151912@nixpkgs.nixlore.dev>
References: <330046@nixpkgs.nixlore.dev> <330046.rc1703151912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330046#discussion_r1727965938
X-GitHub-Login: ambroisie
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

I think making it part of the service is nice, as it could allow introducing a mechanism similar to what is done in [`services.paperless`](https://github.com/NixOS/nixpkgs/blob/c374d94f1536013ca8e92341b540eba4c22f9c62/nixos/modules/services/misc/paperless.nix#L204) to reduce the closure size of the service.

Similarly, `calibre` could depend on `INSTALL_BOOK_AND_ADVANCED_HTML_OPS`'s value.
