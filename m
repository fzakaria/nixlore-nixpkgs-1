From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtk4: fix x64 darwin
Date: Thu, 24 Oct 2024 20:30:54 +0000
Message-ID: <351004.rc1815660771@nixpkgs.nixlore.dev>
In-Reply-To: <351004.rc1815645876@nixpkgs.nixlore.dev>
References: <351004@nixpkgs.nixlore.dev> <351004.rc1815645876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351004#discussion_r1815660771
X-GitHub-Login: emilazy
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

It should be fine, since newer SDKs win: the only reason to conditionalize this is because `apple-sdk_10_15` can fail to evaluate (on `aarch64-darwin`), which is safely covered by the case `lib.versionOlder apple-sdk.version "10.15"`.
