From: "ThinkChaos" <ThinkChaos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/acme: Refactor setup process
Date: Tue, 12 Nov 2024 02:10:40 +0000
Message-ID: <355087.rc1837389311@nixpkgs.nixlore.dev>
In-Reply-To: <355087.patch.84af416af626@nixpkgs.nixlore.dev>
References: <355087@nixpkgs.nixlore.dev> <355087.patch.84af416af626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355087#discussion_r1837389311
X-GitHub-Login: ThinkChaos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/acme/default.nix b/nixos/modules/security/acme/default.nix
> @@ -142,43 +120,72 @@ let
> [...]
> +    '') certConfigs))
> +  );
>  
> +  # This is defined with lib.mkMerge so that we can separate the config per function.
> +  setupService = lib.mkMerge [
> +  {
> +    description = "Set up the ACME certificate renewal infrastructure";
> +    script = ''

Ensure the order is right:
```suggestion
    script = lib.mkBefore ''
```
