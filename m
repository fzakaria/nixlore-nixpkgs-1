From: "henrirosten" <henrirosten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sbomnix: 1.4.5 -> 1.6.1
Date: Mon, 08 Apr 2024 09:32:38 +0000
Message-ID: <299429.rc1555519182@nixpkgs.nixlore.dev>
In-Reply-To: <299429.rc1553802123@nixpkgs.nixlore.dev>
References: <299429@nixpkgs.nixlore.dev> <299429.rc1553802123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299429#discussion_r1555519182
X-GitHub-Login: henrirosten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/sbomnix/default.nix b/pkgs/tools/security/sbomnix/default.nix
> @@ -1,53 +1,85 @@
> [...]
> +
> +    wrapProgram $out/bin/nix_outdated \
> +        --prefix PATH : ${lib.makeBinPath [nix-visualize]}
> +
> +    wrapProgram $out/bin/provenance \
> +        --prefix PATH : ${lib.makeBinPath [nix]}
> +
> +  '';

Fixed the formatting as you suggested in https://github.com/NixOS/nixpkgs/pull/299429/commits/b70f1456dbff1d409d6bfdac072b87b52456c0d0.
I'm also not sure how to combine them the way you suggested, let me know if I should change this somehow.
