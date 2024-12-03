From: "gigamonster256" <gigamonster256@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] skia: enable fontconfig, freetype, and metal on darwin
Date: Tue, 03 Dec 2024 04:39:07 +0000
Message-ID: <361299.rc1867039622@nixpkgs.nixlore.dev>
In-Reply-To: <361299.patch.584f96f40457@nixpkgs.nixlore.dev>
References: <361299@nixpkgs.nixlore.dev> <361299.patch.584f96f40457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361299#discussion_r1867039622
X-GitHub-Login: gigamonster256
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sk/skia/package.nix b/pkgs/by-name/sk/skia/package.nix
> @@ -95,6 +95,10 @@ stdenv.mkDerivation (finalAttrs: {
>      "libwebp"
>    ] ++ lib.optionals enableVulkan [
>      "skia_use_vulkan=true"
> +  ] ++ lib.optionals stdenv.hostPlatform.isDarwin [
> +    "skia_use_fontconfig=true"
> +    "skia_use_freetype=true"
> +    "skia_use_metal=true"

Ladybird requires Metal and appears to be the only consumer of skia.
