From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nexusmods-app: 0.4.1 -> 0.6.1
Date: Sun, 08 Sep 2024 02:37:37 +0000
Message-ID: <331150.rc1749045264@nixpkgs.nixlore.dev>
In-Reply-To: <331150.rc1749031290@nixpkgs.nixlore.dev>
References: <331150@nixpkgs.nixlore.dev> <331150.rc1749031290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331150#discussion_r1749045264
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dotnet/fetch-nupkg/overrides.nix b/pkgs/build-support/dotnet/fetch-nupkg/overrides.nix
> @@ -17,6 +17,28 @@
> [...]
> +    package.overrideAttrs (
> +      old:
> +      let
> +        compareVersion = builtins.compareVersions old.version;
> +      in
> +      # Versions between 11.1.0 and 11.2.0-beta1 (inclusive) need the fix from https://github.com/AvaloniaUI/Avalonia/pull/16835
> +      lib.optionalAttrs
> +        (compareVersion "11.1.0" >= 0 && (compareVersion "11.2.0" < 0 || old.version == "11.2.0-beta1"))

> At a minimum, it seems we can just do optionalAttrs (old.version == "11.1.3"), if we only care about fixing the versions in use by nixpkgs packages.

I think if we did the work to identify released versions that are broken, we might as well put them in a list.

> If this is the kinda thing you'd remove once nexusmods-app bumps to an unaffected Avalonia version, perhaps we should keep it simple and take that approach?

I don't think I'd be motivated to strip it out in a hurry.  It could still be useful outside of nixpkgs.
