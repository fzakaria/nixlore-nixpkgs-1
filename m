From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/snapserver: add extraConfig option
Date: Sun, 02 Feb 2025 20:13:23 +0000
Message-ID: <378693.rc1938570141@nixpkgs.nixlore.dev>
In-Reply-To: <378693.patch.ede014e9a7c7@nixpkgs.nixlore.dev>
References: <378693@nixpkgs.nixlore.dev> <378693.patch.ede014e9a7c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378693#discussion_r1938570141
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/snapserver.nix b/nixos/modules/services/audio/snapserver.nix
> @@ -211,6 +212,15 @@ in
>          '';
>        };
>  
> +      extraConfig = lib.mkOption {
> +        type = lib.types.str;
> +        default = "";
> +        example = "--logging.filter debug";

```suggestion
        type = with lib.types; listOf str;
        default = [ ];
        example = [ "--logging.filter debug" ];
```

Better to ensure proper tokenization.
