From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nexusmods-app: 0.4.1 -> 0.6.1
Date: Sun, 08 Sep 2024 02:16:35 +0000
Message-ID: <331150.rc1749040714@nixpkgs.nixlore.dev>
In-Reply-To: <331150.rc1749031290@nixpkgs.nixlore.dev>
References: <331150@nixpkgs.nixlore.dev> <331150.rc1749031290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331150#discussion_r1749040714
X-GitHub-Login: MattSturgeon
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

> Was retrospy also broken? I thought I had tested everything.

It's using an Avalonia version that has the issue, ~~but maybe they're unafected by it because they're not using whatever XAML feature is broken?~~

I haven't tested, I was just greping the codebase to get a feel for if other packages are using affected Avalonia versions 🙂 

At a minimum, it seems we can just do `optionalAttrs (old.version == "11.1.3")`, if we only care about fixing the versions in use by nixpkgs packages.

If this is the kinda thing you'd remove once nexusmods-app bumps to an unaffected Avalonia version, perhaps we should keep it simple and take that approach?
