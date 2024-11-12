From: "ThinkChaos" <ThinkChaos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/acme: Refactor setup process
Date: Tue, 12 Nov 2024 01:21:27 +0000
Message-ID: <355087.rc1837361817@nixpkgs.nixlore.dev>
In-Reply-To: <355087.patch.84af416af626@nixpkgs.nixlore.dev>
References: <355087@nixpkgs.nixlore.dev> <355087.patch.84af416af626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355087#discussion_r1837361817
X-GitHub-Login: ThinkChaos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/acme/default.nix b/nixos/modules/security/acme/default.nix
> @@ -142,43 +120,72 @@ let
> [...]
> -  in {
> -    description = "Fix owner and group of all ACME certificates";
> +    '') certConfigs))
> +  );
>  
> +  # This is defined with lib.mkMerge so that we can separate the config per function.
> +  setupService = lib.mkMerge [
> +  {

The content of the list should all be indented one more layer. There's already enough changed lines it's worth making it pretty IMO.
