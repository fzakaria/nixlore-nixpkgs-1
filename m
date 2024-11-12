From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/acme: Refactor setup process
Date: Tue, 12 Nov 2024 22:06:29 +0000
Message-ID: <355087.rc1838833686@nixpkgs.nixlore.dev>
In-Reply-To: <355087.rc1837361817@nixpkgs.nixlore.dev>
References: <355087@nixpkgs.nixlore.dev> <355087.rc1837361817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355087#discussion_r1838833686
X-GitHub-Login: m1cr0man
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

Eh, yeah I did want to preserve the git blame but you're right, hardly any of it remains.
