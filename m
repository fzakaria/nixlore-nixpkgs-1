From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] lldap: rust 1.80 compatibility
Date: Thu, 08 Aug 2024 09:07:03 +0000
Message-ID: <333125.rc1709015324@nixpkgs.nixlore.dev>
In-Reply-To: <333125.patch.85042a6ba210@nixpkgs.nixlore.dev>
References: <333125@nixpkgs.nixlore.dev> <333125.patch.85042a6ba210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333125#discussion_r1709015324
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/ldap/lldap/default.nix b/pkgs/servers/ldap/lldap/default.nix
> @@ -20,28 +20,31 @@ let
> [...]
> +
> +  frontend = rustPlatform.buildRustPackage (commonDerivationAttrs // {
> +    pname = commonDerivationAttrs.pname + "-frontend";
> +
>      # `Cargo.lock` has git dependencies, meaning can't use `cargoHash`
>      cargoLock = {
> -      lockFile = ./Cargo.lock;
> +      lockFile = ./Cargo.original.lock;

Can't we use the same cargo.lock everywhere?
