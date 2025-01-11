From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hactool: fix windows cross-compilation
Date: Sat, 11 Jan 2025 01:38:20 +0000
Message-ID: <372773.rc1911794693@nixpkgs.nixlore.dev>
In-Reply-To: <372773.patch.a4ff967c5eac@nixpkgs.nixlore.dev>
References: <372773@nixpkgs.nixlore.dev> <372773.patch.a4ff967c5eac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372773#discussion_r1911794693
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/hactool/package.nix b/pkgs/by-name/ha/hactool/package.nix
> @@ -25,7 +25,7 @@ stdenv.mkDerivation rec {
>    enableParallelBuilding = true;
>  
>    installPhase = ''
> -    install -D hactool $out/bin/hactool
> +    install -D hactool${stdenv.targetPlatform.extensions.executable} $out/bin/hactool${stdenv.targetPlatform.extensions.executable}

```suggestion
    install -D hactool${stdenv.hostPlatform.extensions.executable} $out/bin/hactool${stdenv.hostPlatform.extensions.executable}
```

`stdenv.targetPlatform` seems to be overkill here, see https://nix.dev/tutorials/cross-compilation.html#what-s-a-target-platform.
