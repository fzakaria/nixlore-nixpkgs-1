From: "Smaug123" <Smaug123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet: strip signature files from NuGet
Date: Sat, 13 Jul 2024 16:53:02 +0000
Message-ID: <326785.rc1676857791@nixpkgs.nixlore.dev>
In-Reply-To: <326785.patch.368fc1c5b12a@nixpkgs.nixlore.dev>
References: <326785@nixpkgs.nixlore.dev> <326785.patch.368fc1c5b12a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326785#discussion_r1676857791
X-GitHub-Login: Smaug123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dotnet/make-nuget-deps/default.nix b/pkgs/build-support/dotnet/make-nuget-deps/default.nix
> @@ -1,15 +1,21 @@
> [...]
>  { name, nugetDeps ? import sourceFile, sourceFile ? null }:
>  linkFarmFromDrvs "${name}-nuget-deps" (nugetDeps {
>    fetchNuGet = { pname, version, sha256 ? "", hash ? ""
>      , url ? "https://www.nuget.org/api/v2/package/${pname}/${version}" }:
> -    fetchurl {
> -      name = "${pname}.${version}.nupkg";
> +    let from-source = fetchurl {
> +      name = "${pname}.${version}.nupkg.${url}";

Relying on `sanitizeDerivationName` here.
