From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sbomnix: 1.4.5 -> 1.6.1
Date: Fri, 05 Apr 2024 14:51:27 +0000
Message-ID: <299429.rc1553797309@nixpkgs.nixlore.dev>
In-Reply-To: <299429.patch.4269d8e8e6d1@nixpkgs.nixlore.dev>
References: <299429@nixpkgs.nixlore.dev> <299429.patch.4269d8e8e6d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299429#discussion_r1553797309
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix-visualize/default.nix b/pkgs/tools/package-management/nix-visualize/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    repo = "nix-visualize";
> +    rev = "5b9beae330ac940df56433d347494505e2038904";
> +    hash = "sha256-VgEsR/Odddc7v6oq2tNcVwCYm08PhiqhZJueuEYCR0o=";
> +  };
> +
> +  postInstall = ''
> +    wrapProgram $out/bin/nix-visualize \
> +        --prefix PATH : ${lib.makeBinPath [nix]}

We use two spaces in shell to intend. Also do we really need to prefix nix here? It is almost necessary that people already have that in PATH.
