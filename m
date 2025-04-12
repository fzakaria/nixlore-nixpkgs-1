From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gst_all_1.*: use the same apple-sdk_13 for all subpackages
Date: Sat, 12 Apr 2025 03:20:47 +0000
Message-ID: <398010.rc2040530772@nixpkgs.nixlore.dev>
In-Reply-To: <398010.rc2040507938@nixpkgs.nixlore.dev>
References: <398010@nixpkgs.nixlore.dev> <398010.rc2040507938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398010#discussion_r2040530772
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gstreamer/default.nix b/pkgs/development/libraries/gstreamer/default.nix
> @@ -3,69 +3,48 @@
> [...]
>  }:
>  
> +let
> +  callGstreamerPackage =
> +    path: attrs:
> +    (callPackage path attrs).overrideAttrs (oldAttrs: {
> +      buildInputs = oldAttrs.buildInputs ++ lib.optionals stdenv.hostPlatform.isDarwin [ apple-sdk_13 ];
> +    });

I don't like the noise, but I will oblige. :)
