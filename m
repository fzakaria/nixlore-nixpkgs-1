From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/fish: add functions setting
Date: Thu, 27 Feb 2025 21:58:00 +0000
Message-ID: <377595.rc1974393328@nixpkgs.nixlore.dev>
In-Reply-To: <377595.patch.7a0016b1035e@nixpkgs.nixlore.dev>
References: <377595@nixpkgs.nixlore.dev> <377595.patch.7a0016b1035e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377595#discussion_r1974393328
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/fish.nix b/nixos/modules/programs/fish.nix
> @@ -142,6 +263,24 @@ in
>          type = lib.types.lines;
>        };
>  
> +      functions = lib.mkOption {
> +        type = with lib.types; attrsOf (either lines functionModule);

This `either` is bound to confuse people. I can already see someone putting the entire function call in an attribute (not just the body), and winding up with:
```fish
function name
    function name
        echo "hello world"
    end
end
