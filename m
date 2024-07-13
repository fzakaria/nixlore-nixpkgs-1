From: "Smaug123" <Smaug123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet: strip signature files from NuGet
Date: Sat, 13 Jul 2024 19:26:10 +0000
Message-ID: <326785.rc1676889357@nixpkgs.nixlore.dev>
In-Reply-To: <326785.rc1676822539@nixpkgs.nixlore.dev>
References: <326785@nixpkgs.nixlore.dev> <326785.rc1676822539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326785#discussion_r1676889357
X-GitHub-Login: Smaug123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dotnet/make-nuget-deps/default.nix b/pkgs/build-support/dotnet/make-nuget-deps/default.nix
> @@ -1,15 +1,21 @@
> [...]
>        # containing both.
>        inherit url sha256 hash;
>      };
> +    in
> +    runCommand "${pname}.${version}.nupkg" {
> +      nativeBuildInputs = [ zip ];
> +      ORIGINAL_NUPKG = from-source;
> +      # DOTNET_EXE = "${dotnet-sdk}/bin/dotnet";

That seems reasonable. I'll delete that completely from this PR. (The thing we lose by relying on nuget-to-nix is any handling of certificate revocation, which has to happen at package download time. If this PR were merged as-is right now, then `dotnet restore` at Nix build time would never see packages that contained signatures at all, so any revocation checks would *have* to happen at `fetchNuget` time.)
