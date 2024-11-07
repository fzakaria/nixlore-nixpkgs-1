From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] zellij: 0.40.1 -> 0.41.1
Date: Thu, 07 Nov 2024 12:26:11 +0000
Message-ID: <353630.rc1832596625@nixpkgs.nixlore.dev>
In-Reply-To: <353630.rc1832560558@nixpkgs.nixlore.dev>
References: <353630@nixpkgs.nixlore.dev> <353630.rc1832560558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353630#discussion_r1832596625
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zellij/package.nix b/pkgs/by-name/ze/zellij/package.nix
> @@ -0,0 +1,99 @@
> [...]
> +      --replace-fail 'isahc = "1.7.2"' 'isahc = { version = "1.7.2", default-features = false, features = ["http2", "text-decoding"] }'
> +  '';
> +
> +  nativeBuildInputs = [
> +    mandown
> +    installShellFiles
> +    pkg-config
> +    (lib.getDev curl)

Would you make its inclusion conditional here, or do we consider that it doesn't matter to include this path in the sandbox also on darwin and it will simply not be used then?

For the cross-compilation, I also don't have much experience with this.
