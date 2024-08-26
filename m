From: "camerondugan" <camerondugan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jumper: init at 0-unstable-2024-08-26
Date: Mon, 26 Aug 2024 16:59:06 +0000
Message-ID: <337490.rc1731530155@nixpkgs.nixlore.dev>
In-Reply-To: <337490.rc1731415902@nixpkgs.nixlore.dev>
References: <337490@nixpkgs.nixlore.dev> <337490.rc1731415902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337490#discussion_r1731530155
X-GitHub-Login: camerondugan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ju/jumper/package.nix b/pkgs/by-name/ju/jumper/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +    pkgs.fzf # enables fuzzy finding
> +  ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/bin
> +    cp jumper $out/bin

oh, you're right. I've added the install phase back in, couldn't figure out how to use install -Dm755 jumper -T ''${outputBin}/bin/jumper. So it's just mkdir and cp rn.
