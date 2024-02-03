From: "DanielSidhion" <DanielSidhion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: clarify usage of nuget-to-nix in dotnet.section.md
Date: Sat, 03 Feb 2024 15:08:43 +0000
Message-ID: <285655.rc1477079050@nixpkgs.nixlore.dev>
In-Reply-To: <285655.patch.38048e0fbebe@nixpkgs.nixlore.dev>
References: <285655@nixpkgs.nixlore.dev> <285655.patch.38048e0fbebe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285655#discussion_r1477079050
X-GitHub-Login: DanielSidhion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/dotnet.section.md b/doc/languages-frameworks/dotnet.section.md
> @@ -212,5 +216,44 @@ buildDotnetGlobalTool {
> [...]
> +
> +If you ever need to update the dependencies of a package, you instead do
> +
> +* `nix-build -A package.fetch-deps` to generate the update script for `package`
> +* Run `./result deps.nix` to regenerate the lockfile to `deps.nix`, keep in mind if a location isn't provided, it will write to a temporary path instead
> +* Finally, move the file where needed and look at its contents to confirm it has updated the dependencies.
>  
>  When packaging a new .NET application in nixpkgs, you can tag the [`@NixOS/dotnet`](https://github.com/orgs/nixos/teams/dotnet) team for help and code review.

You should move this bit of text somewhere else, because at the moment it's part of the `#generating-and-updating-nuget-dependencies` section. Based on the text, I think it fits somewhere in `#packaging-a-dotnet-application`.
