From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gst_all_1.*: use the same apple-sdk_13 for all subpackages
Date: Sat, 12 Apr 2025 14:42:01 +0000
Message-ID: <398010.rc2040669945@nixpkgs.nixlore.dev>
In-Reply-To: <398010.patch.e8a40a55b0e3@nixpkgs.nixlore.dev>
References: <398010@nixpkgs.nixlore.dev> <398010.patch.e8a40a55b0e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398010#discussion_r2040669945
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gstreamer/default.nix b/pkgs/development/libraries/gstreamer/default.nix
> @@ -9,42 +9,42 @@
> [...]
> -    (callPackage path attrs).overrideAttrs (oldAttrs: {
> -      buildInputs = oldAttrs.buildInputs ++ lib.optionals stdenv.hostPlatform.isDarwin [ apple-sdk_13 ];
> -    });
> +  gstreamer-apple-sdk = apple-sdk_13;
>  in
>  {
> -  gstreamer = callGstreamerPackage ./core { };
> +  inherit stdenv;

This should be `apple-sdk_gstreamer` a la `apple-sdk_swift` as it is the version of `apple-sdk` used by GStreamer, and we should `inherit` it in the scope (instead of `stdenv`, which we have no reason to inherit now) rather than passing it explicitly to all the packages. Other than that LGTM with the commits squashed.
