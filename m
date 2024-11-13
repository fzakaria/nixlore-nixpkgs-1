From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libbytesize: fix cross compilation
Date: Wed, 13 Nov 2024 13:47:03 +0000
Message-ID: <354886.rc1840311312@nixpkgs.nixlore.dev>
In-Reply-To: <354886.patch.d2bde715f228@nixpkgs.nixlore.dev>
References: <354886@nixpkgs.nixlore.dev> <354886.patch.d2bde715f228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354886#discussion_r1840311312
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libbytesize/package.nix b/pkgs/by-name/li/libbytesize/package.nix
> @@ -51,6 +54,7 @@ stdenv.mkDerivation (finalAttrs: {
>      pcre2
>    ];
>  
> +  doInstallCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;

```suggestion
  doInstallCheck = true;
```

https://github.com/NixOS/nixpkgs/blob/fe6a9751e6a83b2e4297eea17b89cb294eeb8cd6/pkgs/stdenv/generic/make-derivation.nix#L249-L250
