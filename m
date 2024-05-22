From: "f2k1de" <f2k1de@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wireguard: add option preShutdown for commands called before interface deletion
Date: Wed, 22 May 2024 11:47:17 +0000
Message-ID: <310345.rc1609806513@nixpkgs.nixlore.dev>
In-Reply-To: <310345.rc1597579189@nixpkgs.nixlore.dev>
References: <310345@nixpkgs.nixlore.dev> <310345.rc1597579189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310345#discussion_r1609806513
X-GitHub-Login: f2k1de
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

This is copied from the other options which do the same (but at different locations). 
Then this might be changed for all those options and not just this. I would like to do that in a seperate PR then, because it does not just affects the preShutdown option but is more a cleanup for all those options.
