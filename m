From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] dotnet: use unpacked packages in store
Date: Wed, 17 Jul 2024 15:12:46 +0000
Message-ID: <327651.rc1681236789@nixpkgs.nixlore.dev>
In-Reply-To: <327651.rc1679941590@nixpkgs.nixlore.dev>
References: <327651@nixpkgs.nixlore.dev> <327651.rc1679941590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327651#discussion_r1681236789
X-GitHub-Login: GGG-KILLER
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

Oh I see, my knowledge in nix was lacking on this, pretty interesting approach to avoid code duplication
