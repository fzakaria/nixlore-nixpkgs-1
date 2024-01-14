From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmic-greeter: include file cosmic-greeter.toml in the package
Date: Sun, 14 Jan 2024 18:02:39 +0000
Message-ID: <280965.rc1451778644@nixpkgs.nixlore.dev>
In-Reply-To: <280965.rc1451774938@nixpkgs.nixlore.dev>
References: <280965@nixpkgs.nixlore.dev> <280965.rc1451774938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280965#discussion_r1451778644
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

1. What do you mean by "pin all the binaries"? Add it in `buildInputs` is what I'm assuming but not sure.
2. I can't find any documentation about `builtins.toTOML`.
