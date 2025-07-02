From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvidia_x11.mkDriver: use finalAttrs; use fabricmanagerVersion
Date: Wed, 02 Jul 2025 19:44:27 +0000
Message-ID: <421871.rc2180848149@nixpkgs.nixlore.dev>
In-Reply-To: <421871.patch.cd77642de1f5@nixpkgs.nixlore.dev>
References: <421871@nixpkgs.nixlore.dev> <421871.patch.cd77642de1f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421871#discussion_r2180848149
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nvidia-x11/generic.nix b/pkgs/os-specific/linux/nvidia-x11/generic.nix
> @@ -140,199 +140,203 @@ let
> [...]
> +        );
> +    in
> +    {
> +      open = lib.mapNullable (
> +        hash:
> +        callPackage ./open.nix {
> +          inherit hash;
> +          nvidia_x11 = finalAttrs;

I believe you can use `finalAttrs.finalPackage` to access the final derivation, that means you won't need to add `.passthru` everywhere
