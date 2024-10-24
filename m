From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtk4: fix x64 darwin
Date: Thu, 24 Oct 2024 20:16:51 +0000
Message-ID: <351004.rc1815645876@nixpkgs.nixlore.dev>
In-Reply-To: <351004.patch.0d75f35bc4ae@nixpkgs.nixlore.dev>
References: <351004@nixpkgs.nixlore.dev> <351004.patch.0d75f35bc4ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351004#discussion_r1815645876
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gtk/4.x.nix b/pkgs/development/libraries/gtk/4.x.nix
> @@ -165,6 +162,11 @@ stdenv.mkDerivation (finalAttrs: {
>      # Required for GSettings schemas at runtime.
>      # Will be picked up by wrapGAppsHook4.
>      gsettings-desktop-schemas
> +  ] ++ lib.optionals stdenv.hostPlatform.isDarwin [
> +    (darwinMinVersionHook "15.0")
> +  ] ++ lib.optionals (stdenv.hostPlatform.isDarwin
> +                   && lib.versionOlder apple-sdk.version "10.15") [
> +      apple-sdk_10_15

not sure if this logic is totally correct as it seems like a little hack to assume that the current sdk is `apple-sdk` cause it could be propagated by some other package or something.

but this still should be good enough as is limited to just x64 Darwin.
