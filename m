From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] darwin.system_cmds: 735.50.6 -> 970.0.4
Date: Sat, 16 Mar 2024 03:30:55 +0000
Message-ID: <296321.rc1527045440@nixpkgs.nixlore.dev>
In-Reply-To: <296321.rc1527028034@nixpkgs.nixlore.dev>
References: <296321@nixpkgs.nixlore.dev> <296321.rc1527028034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296321#discussion_r1527045440
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/CoreSymbolication/default.nix b/pkgs/os-specific/darwin/CoreSymbolication/default.nix
> @@ -1,8 +1,33 @@
> [...]
> +let
> +  inherit
> +    (
> +      if stdenvNoCC.isx86_64 then
> +        {
> +          version = "10.12";
> +          stubs = darwin-stubs;
> +        }

I force-pushed an update to add the stubs to the SDK and updated CoreSymbolication to use them.
