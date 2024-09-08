From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nexusmods-app: 0.4.1 -> 0.6.1
Date: Sun, 08 Sep 2024 01:37:36 +0000
Message-ID: <331150.rc1749031290@nixpkgs.nixlore.dev>
In-Reply-To: <331150@nixpkgs.nixlore.dev>
References: <331150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331150#discussion_r1749031290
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

This could become fragile, if the fix is backported to 11.1.x as we'd have:

- 11.1.{0-3} needs-patch
- 11.1.4 fixed (hypothetical backport)
- 11.2.0-beta1 needs-patch
- 11.2.0 fixed (not yet released)

For now, this is a hypothetical though...

Since it's a reasonably [short version range](https://github.com/AvaloniaUI/Avalonia/tags), maybe we could just implement a whitelist instead of doing semver comparisons?

```nix
affectedVersions = [
  "11.1.0-beta1"
  "11.1.0-beta2"
  "11.1.0-rc1"
  "11.1.0-rc2"
  "11.1.0"
  "11.1.1"
  "11.1.2-rc1"
  "11.1.2"
  "11.1.3"
  "11.2.0-beta1"
]
```
