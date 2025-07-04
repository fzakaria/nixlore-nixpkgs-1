From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] lib/types.nix: implement getSubOptions for either
Date: Fri, 04 Jul 2025 03:56:03 +0000
Message-ID: <422272.rc2184267170@nixpkgs.nixlore.dev>
In-Reply-To: <422272.patch.b18d7a308955@nixpkgs.nixlore.dev>
References: <422272@nixpkgs.nixlore.dev> <422272.patch.b18d7a308955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422272#discussion_r2184267170
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/tor.nix b/nixos/modules/services/security/tor.nix
> @@ -205,6 +212,7 @@ let
>    optionFlags = lib.mkOption {
>      type = with lib.types; listOf str;
>      default = [ ];
> +    internal = true;

I'm not entirely sure about this one, from my reading of the module it looks like `flags` isn't supposed to be set by users directly, it's calculated from the per-flag attributes.
