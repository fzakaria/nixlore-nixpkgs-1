From: "chiroptical" <chiroptical@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] erlang: 25.3.2.13 -> 25.3.2.15, erlang_26: 26.2.5.1 -> 26.2.5.4, erlang_27: 27.0.1 -> 27.1.2
Date: Sat, 19 Oct 2024 17:50:39 +0000
Message-ID: <349428.c2424107108@nixpkgs.nixlore.dev>
In-Reply-To: <349428@nixpkgs.nixlore.dev>
References: <349428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349428#issuecomment-2424107108
X-GitHub-Login: chiroptical
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Currently still building but the so far failing dependency now build
> 
> ```diff
> 
> diff --git a/pkgs/servers/pleroma/default.nix b/pkgs/servers/pleroma/default.nix
> 
> index 565fb8ad52e3..2d56d3d3f4c9 100644
> 
> --- a/pkgs/servers/pleroma/default.nix
> 
> +++ b/pkgs/servers/pleroma/default.nix
> 
> @@ -1,5 +1,6 @@
> 
>  {
> 
>    lib,
> 
> +  stdenv,
> 
>    beamPackages,
> 
>    fetchFromGitHub,
> 
>    fetchFromGitLab,
> 
> @@ -11,6 +12,7 @@
> 
>    vips,
> 
>    pkg-config,
> 
>    glib,
> 
> +  darwin,
> 
>    ...
> 
>  }:
> 
>  
> 
> @@ -94,7 +96,7 @@ beamPackages.mixRelease rec {
> 
>          buildInputs = [
> 
>            vips
> 
>            glib.dev
> 
> -        ];
> 
> +        ] ++ lib.optionals stdenv.isDarwin [ darwin.apple_sdk.frameworks.Foundation darwin.apple_sdk.frameworks.AppKit darwin.apple_sdk.frameworks.Kerberos ];
> 
>          VIX_COMPILATION_MODE = "PLATFORM_PROVIDED_LIBVIPS";
> 
>        };
> 
>  
> 
> ```
> 
> 
> 
> edit: build succeeded

Want me to add this to this PR or do you want to merge it prior to this?
