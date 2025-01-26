From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] epsonscan2: 6.7.70.0 -> 6.7.70.0-01-2025, pin boost, minor refactor
Date: Sun, 26 Jan 2025 00:02:49 +0000
Message-ID: <375409.rc1929630049@nixpkgs.nixlore.dev>
In-Reply-To: <375409.patch.432c7e10d722@nixpkgs.nixlore.dev>
References: <375409@nixpkgs.nixlore.dev> <375409.patch.432c7e10d722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375409#discussion_r1929630049
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ep/epsonscan2/package.nix b/pkgs/by-name/ep/epsonscan2/package.nix
> @@ -152,22 +154,27 @@ stdenv.mkDerivation {
> [...]
> +        withNonFreePlugins = true;
> +        withGui = false;
> +      }
> +      ```
>      '';
>      homepage = "https://support.epson.net/linux/en/epsonscan2.php";
> -    platforms = [ "x86_64-linux" ];
> +    platforms = lib.systems.inspect.patternLogicalAnd lib.systems.inspect.patterns.isUnix lib.systems.inspect.patterns.isx86;

```suggestion
    platforms = lib.systems.inspect.patternLogicalAnd lib.systems.inspect.patterns.isLinux lib.systems.inspect.patterns.isx86;
```
Package is not relevant for Darwin
