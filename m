From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/39] Get julia working on aarch64-darwin
Date: Fri, 07 Jun 2024 19:38:24 +0000
Message-ID: <317900.rc1631618912@nixpkgs.nixlore.dev>
In-Reply-To: <317900.patch.cb69395a4120@nixpkgs.nixlore.dev>
References: <317900@nixpkgs.nixlore.dev> <317900.patch.cb69395a4120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317900#discussion_r1631618912
X-GitHub-Login: NickCao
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

This is IFD (import from derivation), which is generally not allowed in nixpkgs.
