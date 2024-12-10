From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dotnet: improve EOL evaluation errors
Date: Tue, 10 Dec 2024 01:53:22 +0000
Message-ID: <363439.rc1877055582@nixpkgs.nixlore.dev>
In-Reply-To: <363439.rc1875189834@nixpkgs.nixlore.dev>
References: <363439@nixpkgs.nixlore.dev> <363439.rc1875189834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363439#discussion_r1877055582
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dotnet/wrapper.nix b/pkgs/development/compilers/dotnet/wrapper.nix
> @@ -22,7 +22,14 @@
> [...]
>  stdenvNoCC.mkDerivation (finalAttrs: {
>    pname = "${unwrapped.pname}-wrapped";
> -  inherit (unwrapped) version meta;
> +  inherit (unwrapped) version;
> +
> +  meta = {
> +    description = "${unwrapped.meta.description} (wrapper)";
> +    maintainers = with lib.maintainers; [ corngood ];

> If this wasn't an issue for other compilers which are used much more widely than .NET I don't see why this should be an issue for us

Because dotnet is the only compiler I know of in Nixpkgs that gets EOL'd via insecure.

Btw, why is the compiler EOL'd anyways? Isn't only the runtime relevant for security? Not to deep into dotnet to know the details here.

> Users are putting themselves **and others** (on their local network, chat apps, social networks, shared devices and more) at risk by using .NET 6 and/or 7. I don't think this should be easy nor painless to do. It should cause as big of an annoyance as possible so they actually think about what they're doing and maintainers actually do something about it.

Having to put it in permittedInsecure is annoyance enough. Anything past that is *extremely* unnecessary.
