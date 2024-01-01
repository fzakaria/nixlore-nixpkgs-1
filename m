From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] dosbox-staging: fix Darwin build
Date: Mon, 01 Jan 2024 19:45:59 +0000
Message-ID: <276944.rc1439076630@nixpkgs.nixlore.dev>
In-Reply-To: <276944.patch.4c57072292a8@nixpkgs.nixlore.dev>
References: <276944@nixpkgs.nixlore.dev> <276944.patch.4c57072292a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276944#discussion_r1439076630
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/dosbox-staging/package.nix b/pkgs/by-name/do/dosbox-staging/package.nix
> @@ -87,7 +120,13 @@ stdenv.mkDerivation (finalAttrs: {
>      SDL2_image
>      SDL2_net
>      speexdsp
> -  ];
> +  ] ++ lib.optionals stdenv.isLinux [
> +    alsa-lib
> +  ] ++ lib.optionals stdenv.hostPlatform.isDarwin (with darwin.apple_sdk.frameworks; [

```suggestion
  ] ++ lib.optionals stdenv.isDarwin (with darwin.apple_sdk.frameworks; [
```

that's consistent with stdenv.isLinux
