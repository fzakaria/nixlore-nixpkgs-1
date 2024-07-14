From: "Smaug123" <Smaug123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet: strip signature files from NuGet
Date: Sun, 14 Jul 2024 20:28:01 +0000
Message-ID: <326785.rc1677200274@nixpkgs.nixlore.dev>
In-Reply-To: <326785.rc1677199182@nixpkgs.nixlore.dev>
References: <326785@nixpkgs.nixlore.dev> <326785.rc1677199182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326785#discussion_r1677200274
X-GitHub-Login: Smaug123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dotnet/make-nuget-deps/default.nix b/pkgs/build-support/dotnet/make-nuget-deps/default.nix
> @@ -1,14 +1,35 @@
> [...]
> +        # valid here, because nuget-to-nix does not generate a deps.nix
> +        # containing both.
> +        inherit url sha256 hash;
> +      };
> +      dontUnpack = true;
> +      installPhase = ''
> +        runHook preInstall
> +        install -Dm644 "$src" "$out"

(Running an end-to-end test with that now.)
