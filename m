From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bash-language-server: fix broken package
Date: Sat, 10 Aug 2024 17:19:36 +0000
Message-ID: <333701.rc1712677462@nixpkgs.nixlore.dev>
In-Reply-To: <333701.patch.f327119de8f8@nixpkgs.nixlore.dev>
References: <333701@nixpkgs.nixlore.dev> <333701.patch.f327119de8f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333701#discussion_r1712677462
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/bash-language-server/package.nix b/pkgs/by-name/ba/bash-language-server/package.nix
> @@ -19,9 +19,8 @@ stdenv.mkDerivation (finalAttrs: {
>      hash = "sha256-yJ81oGd9aNsWQMLvDSgMVVH1//Mw/SVFYFIPsJTQYzE=";
>    };
>  
> -  pnpmWorkspace = "bash-language-server";
>    pnpmDeps = pnpm_8.fetchDeps {
> -    inherit (finalAttrs) pname version src pnpmWorkspace;

An explanation in the commit message for this change would be nice. `pnpmWorkspace` is an attribute added to support here:

https://github.com/NixOS/nixpkgs/pull/323493
