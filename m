From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gst_all_1.*: use the same apple-sdk_13 for all subpackages
Date: Sat, 12 Apr 2025 02:13:33 +0000
Message-ID: <398010.rc2040507938@nixpkgs.nixlore.dev>
In-Reply-To: <398010.patch.e8a40a55b0e3@nixpkgs.nixlore.dev>
References: <398010@nixpkgs.nixlore.dev> <398010.patch.e8a40a55b0e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398010#discussion_r2040507938
X-GitHub-Login: emilazy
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

Let’s avoid `overrideAttrs` and spooky action at a distance – we can do this like Qt 6 by including `apple-sdk_gstreamer = apple-sdk_13;` in the scope and listing it in the `buildInputs` of each sub‐package. A little noisy, but explicit, and crucially centralizes the SDK version decision.
