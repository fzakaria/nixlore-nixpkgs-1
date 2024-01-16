From: "Philipp-M" <Philipp-M@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmic-greeter: include file cosmic-greeter.toml in the package
Date: Tue, 16 Jan 2024 10:41:12 +0000
Message-ID: <280965.rc1453245008@nixpkgs.nixlore.dev>
In-Reply-To: <280965.rc1451774938@nixpkgs.nixlore.dev>
References: <280965@nixpkgs.nixlore.dev> <280965.rc1451774938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280965#discussion_r1453245008
X-GitHub-Login: Philipp-M
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosmic-greeter/package.nix b/pkgs/by-name/co/cosmic-greeter/package.nix
> @@ -48,6 +48,10 @@ rustPlatform.buildRustPackage rec {
>      "target/${rust.lib.toRustTargetSpecShort stdenv.hostPlatform}/release/cosmic-greeter"
>    ];
>  
> +  postInstall = ''
> +    install -m644 -D cosmic-greeter.toml $out/etc/greetd/cosmic-greeter.toml

Only disadvantage with pinning is, that it obviously introduces the additional dependency `cage`.
(In case a different compositor than `cage` is used)
