From: "Philipp-M" <Philipp-M@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmic-greeter: include file cosmic-greeter.toml in the package
Date: Sun, 14 Jan 2024 19:17:11 +0000
Message-ID: <280965.rc1451788382@nixpkgs.nixlore.dev>
In-Reply-To: <280965.rc1451774938@nixpkgs.nixlore.dev>
References: <280965@nixpkgs.nixlore.dev> <280965.rc1451774938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280965#discussion_r1451788382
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

I mean something like `$out/bin/cosmic-greeter` and `${cage}/bin/cage` in the `command` attribute in the `default_session` in the TOML file.

Whoops just checked, `toTOML` was never implemented in nix core (I just skimmed https://github.com/NixOS/nix/issues/3929 and thought since it was closed, that it was implemented...)

In that case (also since `$out` is an env var so not easily injectable in a nix eval context) I'd do something like this:

```suggestion
    sed -i "s|cage -s -- cosmic-greeter|${cage}/bin/cage -s -- $out/bin/cosmic-greeter|" cosmic-greeter.toml
    install -m644 -D cosmic-greeter.toml $out/etc/greetd/cosmic-greeter.toml
```
