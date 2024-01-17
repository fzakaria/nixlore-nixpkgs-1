From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmic-greeter: include file cosmic-greeter.toml in the package
Date: Wed, 17 Jan 2024 05:41:34 +0000
Message-ID: <280965.rc1454634861@nixpkgs.nixlore.dev>
In-Reply-To: <280965.rc1451774938@nixpkgs.nixlore.dev>
References: <280965@nixpkgs.nixlore.dev> <280965.rc1451774938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280965#discussion_r1454634861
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

This [draft] PR is exactly because I want to create a NixOS module. Initially, I thought it would be better to just include the upstream TOML file in the package itself. But it also makes sense to have it in the module itself and omit it from the package.

I assume it is okay to close this PR, then?
