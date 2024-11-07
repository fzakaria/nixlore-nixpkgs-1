From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] zellij: 0.40.1 -> 0.41.1
Date: Thu, 07 Nov 2024 12:40:22 +0000
Message-ID: <353630.rc1832615446@nixpkgs.nixlore.dev>
In-Reply-To: <353630.rc1832560558@nixpkgs.nixlore.dev>
References: <353630@nixpkgs.nixlore.dev> <353630.rc1832560558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353630#discussion_r1832615446
X-GitHub-Login: tjni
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

I've been thinking about it a little more, and I think we should just keep it like this for now. There's probably a nice solution for this somewhere, but I'll mull it over some more separately.
