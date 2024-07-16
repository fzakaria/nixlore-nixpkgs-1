From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] dotnet: use unpacked packages in store
Date: Tue, 16 Jul 2024 19:58:29 +0000
Message-ID: <327651.rc1679998866@nixpkgs.nixlore.dev>
In-Reply-To: <327651.rc1679941590@nixpkgs.nixlore.dev>
References: <327651@nixpkgs.nixlore.dev> <327651.rc1679941590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327651#discussion_r1679998866
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dotnet/build-dotnet-module/fetch-deps.sh b/pkgs/build-support/dotnet/build-dotnet-module/fetch-deps.sh
> @@ -1,111 +1,22 @@
> [...]
> -export DOTNET_CLI_TELEMETRY_OPTOUT=1
> +phases="
> +    ${prePhases[*]:-}
> +    unpackPhase
> +    patchPhase
> +    ${preConfigurePhases[*]:-}
> +    configurePhase
> +" genericBuild

Yeah, it's based on the phase documentation in 

> ### Building a `stdenv` package in `nix-shell` {#sec-building-stdenv-package-in-nix-shell}

I did something similar for fetching deps in VMR.

Alternatively we could override some phases and run all of `genericBuild`.  I slightly prefer this way so far.
