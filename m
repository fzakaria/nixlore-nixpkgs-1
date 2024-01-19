From: "D3vil0p3r" <D3vil0p3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] htb-toolkit: init at unstable-2024-01-17
Date: Fri, 19 Jan 2024 20:08:40 +0000
Message-ID: <281650.rc1459683029@nixpkgs.nixlore.dev>
In-Reply-To: <281650.rc1459501755@nixpkgs.nixlore.dev>
References: <281650@nixpkgs.nixlore.dev> <281650.rc1459501755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281650#discussion_r1459683029
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ht/htb-toolkit/package.nix b/pkgs/by-name/ht/htb-toolkit/package.nix
> @@ -0,0 +1,85 @@
> [...]
> +  ] ++ lib.optionals stdenv.isDarwin [
> +    darwin.apple_sdk.frameworks.Security
> +  ];
> +
> +  propagateBuildInputs = [
> +    (nerdfonts.override { fonts = [ "NerdFontsSymbolsOnly" ]; })
> +    coreutils
> +    noto-fonts-color-emoji

Yes. I think you are right. For now I remove that, because actually it has no effect. Thanks. In the future I will try to create a module for it.
