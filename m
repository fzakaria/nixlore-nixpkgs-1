From: "henrirosten" <henrirosten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sbomnix: 1.4.5 -> 1.6.1
Date: Mon, 08 Apr 2024 09:30:27 +0000
Message-ID: <299429.rc1555516215@nixpkgs.nixlore.dev>
In-Reply-To: <299429.rc1553797309@nixpkgs.nixlore.dev>
References: <299429@nixpkgs.nixlore.dev> <299429.rc1553797309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299429#discussion_r1555516215
X-GitHub-Login: henrirosten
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

Fixed the formatting in https://github.com/NixOS/nixpkgs/pull/299429/commits/32670b1f0a70f04acd77e2cc8e9d40b68c7e1a6c.
I wanted to include `nix` here to explicitly state the dependency. It's true it should already be in the PATH, and we can leave it out if you prefer not having it explicitly stated the way it now is.
