From: "Smaug123" <Smaug123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet: strip signature files from NuGet
Date: Sun, 14 Jul 2024 17:59:16 +0000
Message-ID: <326785.rc1677179165@nixpkgs.nixlore.dev>
In-Reply-To: <326785.rc1676822539@nixpkgs.nixlore.dev>
References: <326785@nixpkgs.nixlore.dev> <326785.rc1676822539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326785#discussion_r1677179165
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

This depends on `NUGET_CERT_REVOCATION_MODE`. I generally work with that variable set to `offline` so that it checks only against the SDK's bundled lists, but that's because I'm usually behind a firewall and don't have access to the Internet.
