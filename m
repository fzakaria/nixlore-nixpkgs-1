From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet: strip signature files from NuGet
Date: Sun, 14 Jul 2024 15:01:17 +0000
Message-ID: <326785.rc1677152232@nixpkgs.nixlore.dev>
In-Reply-To: <326785.rc1676822539@nixpkgs.nixlore.dev>
References: <326785@nixpkgs.nixlore.dev> <326785.rc1676822539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326785#discussion_r1677152232
X-GitHub-Login: corngood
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

Do you think revocation lists would be distributed in the sdk, or would it always need to be online in order to check for revocation?
