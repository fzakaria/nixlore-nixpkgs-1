From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shh: rev2 enhancements to path handling, manpages, shell-completion
Date: Thu, 15 May 2025 13:50:28 +0000
Message-ID: <402678.rc2091225673@nixpkgs.nixlore.dev>
In-Reply-To: <402678.patch.3dc449dadbc5@nixpkgs.nixlore.dev>
References: <402678@nixpkgs.nixlore.dev> <402678.patch.3dc449dadbc5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402678#discussion_r2091225673
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shh/package.nix b/pkgs/by-name/sh/shh/package.nix
> @@ -42,8 +82,23 @@ rustPlatform.buildRustPackage rec {
>      iproute2
>    ];
>  
> +  # todo elvish
> +  postInstall = ''

```suggestion
  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
```
