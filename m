From: "isabelroses" <isabelroses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/akkoma: remove IFD
Date: Tue, 18 Feb 2025 17:19:16 +0000
Message-ID: <382944.rc1960178652@nixpkgs.nixlore.dev>
In-Reply-To: <382944.rc1960017147@nixpkgs.nixlore.dev>
References: <382944@nixpkgs.nixlore.dev> <382944.rc1960017147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382944#discussion_r1960178652
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/akkoma.nix b/nixos/modules/services/web-apps/akkoma.nix
> @@ -129,17 +128,21 @@ let
> [...]
> +    else if isIpv6Localhost then
> +      "{0,0,0,0,0,0,0,1}"
> +    else
> +      let
> +        inherit (lib.network.ipv6.fromString addr) address;
> +        parsed = lib.map (x: if x != "0" then "16#${x}" else x) (lib.splitString ":" address);
> +      in
> +      "{${lib.concatStringsSep "," parsed}}";

I wrote some tests for the original parser, https://gist.github.com/isabelroses/29fa2c486be8caf8e126b3c6d368e2e1. I'm noticing your changes cause it to fail. Feel free to correct me if I'm wrong.
