From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet: strip signature files from NuGet
Date: Sun, 14 Jul 2024 19:04:08 +0000
Message-ID: <326785.rc1677188953@nixpkgs.nixlore.dev>
In-Reply-To: <326785.rc1676955534@nixpkgs.nixlore.dev>
References: <326785@nixpkgs.nixlore.dev> <326785.rc1676955534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326785#discussion_r1677188953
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

I'm okay with what's in here now, but I was wondering about 

> I guess if I removed the .${url} from the end again, but kept the custom name, we could reuse whatever's already in people's stores from fetchNuget as of current master.

Maybe we should still do this, to save some downloads?

We'd just need to come up with a name for the stripped version I guess.  Does it need to end with .nupkg?  If so, maybe `"${pname}.${version}-stripped.nupkg"` or even `"stripped-${pname}.${version}.nupkg" if the end of the filename matters?
