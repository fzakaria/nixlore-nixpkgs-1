From: "MilesCranmer" <MilesCranmer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/39] Get julia working on aarch64-darwin
Date: Fri, 07 Jun 2024 22:59:20 +0000
Message-ID: <317900.rc1631767907@nixpkgs.nixlore.dev>
In-Reply-To: <317900.rc1631618912@nixpkgs.nixlore.dev>
References: <317900@nixpkgs.nixlore.dev> <317900.rc1631618912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317900#discussion_r1631767907
X-GitHub-Login: MilesCranmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/julia/generic.nix b/pkgs/development/compilers/julia/generic.nix
> @@ -48,29 +60,60 @@ stdenv.mkDerivation rec {
> [...]
> +      '';
> +      macosProductVersionStr = builtins.readFile "${macosProductVersion}";
> +      macosPlatformVersion = pkgs.runCommand "macos-platform-version" { } ''
> +        echo "Running xcrun..."
> +        echo -n $(${pkgs.xcbuild}/bin/xcrun --show-sdk-version) > $out
> +        echo "macOS platform version: $(cat $out)"
> +      '';
> +      macosPlatformVersionStr = builtins.readFile "${macosPlatformVersion}";

Thanks, I see. Any tips on getting this info through? Otherwise we could alway go back to hardcoding it I suppose.
