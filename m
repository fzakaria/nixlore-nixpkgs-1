From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nexusmods-app: 0.4.1 -> 0.6.1
Date: Sun, 08 Sep 2024 01:54:48 +0000
Message-ID: <331150.rc1749035544@nixpkgs.nixlore.dev>
In-Reply-To: <331150.rc1749031290@nixpkgs.nixlore.dev>
References: <331150@nixpkgs.nixlore.dev> <331150.rc1749031290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331150#discussion_r1749035544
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

I only found one other affected packgae in nixpkgs ([retrospy](https://github.com/NixOS/nixpkgs/blob/9654ce30c522da850f51a56981bde734b7ce4aaf/pkgs/by-name/re/retrospy/deps.nix#L5)), which is using the exact same version as nexusmods-app; `11.1.3`.

I also found [beatsabermodmanager](https://github.com/NixOS/nixpkgs/blob/9654ce30c522da850f51a56981bde734b7ce4aaf/pkgs/by-name/be/beatsabermodmanager/deps.nix#L5) using `11.0.999-cibuild0030643-beta`, not sure if it is affected or not.

If that's all we need to worry about, then maybe the version matching here doesn't need to be perfect. Let me know which approach you prefer; semver vs whitelist. And how robust each should be.
