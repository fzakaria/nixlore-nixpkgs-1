From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nexusmods-app: 0.4.1 -> 0.6.1
Date: Sun, 08 Sep 2024 02:07:24 +0000
Message-ID: <331150.rc1749038555@nixpkgs.nixlore.dev>
In-Reply-To: <331150.rc1749031290@nixpkgs.nixlore.dev>
References: <331150@nixpkgs.nixlore.dev> <331150.rc1749031290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331150#discussion_r1749038555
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

I'm pretty sure I tested `beatsabermodmanager`, so it's probably fine.  side note: if you run `fetch-deps` on it, it fails to build afterward :shrug:  

Was `retrospy` also broken?  I thought I had tested everything.

I don't really have a strong opinion on the version thing.  In either case it'll only need to be touched when someone adds or updates a package and it's broken.
