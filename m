From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtk4: fix x64 darwin
Date: Thu, 24 Oct 2024 19:47:01 +0000
Message-ID: <351004.rc1815615289@nixpkgs.nixlore.dev>
In-Reply-To: <351004.patch.0d75f35bc4ae@nixpkgs.nixlore.dev>
References: <351004@nixpkgs.nixlore.dev> <351004.patch.0d75f35bc4ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351004#discussion_r1815615289
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gtk/4.x.nix b/pkgs/development/libraries/gtk/4.x.nix
> @@ -131,8 +131,9 @@ stdenv.mkDerivation (finalAttrs: {
>      libXi
>      libXrandr
>      libXrender
> -  ]) ++ lib.optionals stdenv.hostPlatform.isDarwin [
> -    AppKit
> +  ]) ++ lib.optionals (stdenv.hostPlatform.isDarwin
> +                    && lib.versionOlder apple-sdk.version "10.15") [
> +    apple-sdk_10_15

It looks like they don’t have any version conditional to only use this picker on 10.15, so I think we should probably also use `(darwinMinVersionHook "15.0")`, and add both to `propagatedBuildInputs` so that downstream derivations get the appropriate SDK and deployment target.
