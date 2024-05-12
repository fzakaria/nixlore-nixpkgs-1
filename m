From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wireguard: add option preShutdown for commands called before interface deletion
Date: Sun, 12 May 2024 08:16:41 +0000
Message-ID: <310345.rc1597579189@nixpkgs.nixlore.dev>
In-Reply-To: <310345.patch.7533d4407935@nixpkgs.nixlore.dev>
References: <310345@nixpkgs.nixlore.dev> <310345.patch.7533d4407935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310345#discussion_r1597579189
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/wireguard.nix b/nixos/modules/services/networking/wireguard.nix
> @@ -80,6 +80,15 @@ let
>          description = "Commands called at the end of the interface setup.";
>        };
>  
> +      preShutdown = mkOption {
> +        example = literalExpression ''"''${pkgs.iproute2}/bin/ip netns del foo"'';
> +        default = "";
> +        type = with types; coercedTo (listOf str) (concatStringsSep "\n") lines;

I think `lines` by itself already suffices.
