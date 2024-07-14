From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet: strip signature files from NuGet
Date: Sun, 14 Jul 2024 14:59:53 +0000
Message-ID: <326785.rc1677152046@nixpkgs.nixlore.dev>
In-Reply-To: <326785.rc1676955534@nixpkgs.nixlore.dev>
References: <326785@nixpkgs.nixlore.dev> <326785.rc1676955534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326785#discussion_r1677152046
X-GitHub-Login: corngood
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

Ah yeah, that's because the default source url is the v2 version which is `"https://www.nuget.org/api/v2/package/${pname}/${version}"` :(

I'm fine with keeping the explicit name for both the stripped and src ones.  one of them could have a suffix to differentiate them, but I don't think we should put the whole url in the name.
