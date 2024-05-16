From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] duckstation: 0.1-6292 -> 0.1-6658
Date: Thu, 16 May 2024 07:05:03 +0000
Message-ID: <309064.rc1602732541@nixpkgs.nixlore.dev>
In-Reply-To: <309064.rc1601627778@nixpkgs.nixlore.dev>
References: <309064@nixpkgs.nixlore.dev> <309064.rc1601627778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309064#discussion_r1602732541
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/du/duckstation/package.nix b/pkgs/by-name/du/duckstation/package.nix
> @@ -57,27 +65,34 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +  qtWrapperArgs =
> +    let
> +      libPath = lib.makeLibraryPath ([
> +        vulkan-loader
> +      ] ++ cubeb.passthru.backendLibs);
> +    in [
> +      "--prefix LD_LIBRARY_PATH : ${libPath}"
> +    ];

> I split this in a separate commit.

That's good idea, but still, now in the 3rd commit, the `qtWrapperArgs` and the `installCheckPhase` switched places after the reformat commit for no real reason.
