From: "Smaug123" <Smaug123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet: strip signature files from NuGet
Date: Sat, 13 Jul 2024 22:10:24 +0000
Message-ID: <326785.rc1676959576@nixpkgs.nixlore.dev>
In-Reply-To: <326785.rc1676955534@nixpkgs.nixlore.dev>
References: <326785@nixpkgs.nixlore.dev> <326785.rc1676955534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326785#discussion_r1676959576
X-GitHub-Login: Smaug123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dotnet/make-nuget-deps/default.nix b/pkgs/build-support/dotnet/make-nuget-deps/default.nix
> @@ -1,14 +1,30 @@
> [...]
> +    stdenvNoCC.mkDerivation {
>        name = "${pname}.${version}.nupkg";
> -      # There is no need to verify whether both sha256 and hash are
> -      # valid here, because nuget-to-nix does not generate a deps.nix
> -      # containing both.
> -      inherit url sha256 hash;
> +      src = fetchurl {
> +        name = "${pname}.${version}.nupkg.${url}";

I guess if I removed the `.${url}` from the end again, but kept the custom `name`, we could reuse whatever's already in people's stores from `fetchNuget` as of current master. But I don't have a strong opinion; I'm currently running a `nixpkgs-review` with the `name` omitted entirely.
