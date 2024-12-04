From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchgit: add git signature verification
Date: Wed, 04 Dec 2024 22:45:09 +0000
Message-ID: <330457.rc1870379495@nixpkgs.nixlore.dev>
In-Reply-To: <330457.rc1826883649@nixpkgs.nixlore.dev>
References: <330457@nixpkgs.nixlore.dev> <330457.rc1826883649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330457#discussion_r1870379495
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchgit/default.nix b/pkgs/build-support/fetchgit/default.nix
> @@ -87,6 +92,16 @@ stdenvNoCC.mkDerivation {
>      export HOME=$PWD
>    '';
>  
> +  # if verifyTag enabled assume rev to be a tag and include it in the .git directory
> +  NIX_PREFETCH_GIT_CHECKOUT_HOOK = if verifyTag then ''

@flandweber Philip is presumably talking about [setup hooks](https://nixos.org/manual/nixpkgs/unstable/#ssec-setup-hooks).
