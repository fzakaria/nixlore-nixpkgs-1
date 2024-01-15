From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmic-greeter: include file cosmic-greeter.toml in the package
Date: Mon, 15 Jan 2024 04:28:40 +0000
Message-ID: <280965.rc1451918853@nixpkgs.nixlore.dev>
In-Reply-To: <280965.rc1451774938@nixpkgs.nixlore.dev>
References: <280965@nixpkgs.nixlore.dev> <280965.rc1451774938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280965#discussion_r1451918853
X-GitHub-Login: thefossguy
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

Yeah, now that I think of it, it makes sense to have it in `programs.cosmic-greeter`. At which point, I should instead work on getting it in `services.xserver.display-manager.cosmic-greeter`. What do you think?
