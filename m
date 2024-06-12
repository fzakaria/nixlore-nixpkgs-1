From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tocpdf: init at 0.3.3
Date: Wed, 12 Jun 2024 08:06:56 +0000
Message-ID: <319145.rc1636012431@nixpkgs.nixlore.dev>
In-Reply-To: <319145.patch.4098898ff6d5@nixpkgs.nixlore.dev>
References: <319145@nixpkgs.nixlore.dev> <319145.patch.4098898ff6d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319145#discussion_r1636012431
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/tocpdf/package.nix b/pkgs/by-name/to/tocpdf/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Automatic CLI tool for generating outline of PDFs based on the table of contents";
> +    homepage = "https://github.com/kszenes/tocPDF";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ dansbandit ];
> +    mainProgram = "tocPDF";
> +  };

```suggestion
  meta = {
    description = "Automatic CLI tool for generating outline of PDFs based on the table of contents";
    homepage = "https://github.com/kszenes/tocPDF";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [ dansbandit ];
    mainProgram = "tocPDF";
  };
```
could you avoid `with lib` here? It may cause a confusion. refer: https://github.com/NixOS/nixpkgs/issues/208242
