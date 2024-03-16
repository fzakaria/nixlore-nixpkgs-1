From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] darwin.system_cmds: 735.50.6 -> 970.0.4
Date: Sat, 16 Mar 2024 03:17:57 +0000
Message-ID: <296321.rc1527038260@nixpkgs.nixlore.dev>
In-Reply-To: <296321.rc1527028034@nixpkgs.nixlore.dev>
References: <296321@nixpkgs.nixlore.dev> <296321.rc1527028034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296321#discussion_r1527038260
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

Sure. I can push the stubs to the SDK, so they can be different depending on the SDK. Currently, darwin.darwin-stubs is hardcoded to the 10.12 SDK. For the 11.0 SDK, I just link the ones from the SDK itself, but they can eventually be replaced by generated stubs. That would let me use the stubs unconditionally in CoreSymbolication.
