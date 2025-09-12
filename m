From: "rawkode" <rawkode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ssh: use override priorities to set SSH_AUTH_SOCK
Date: Fri, 12 Sep 2025 12:10:29 +0000
Message-ID: <400878.rc2344053342@nixpkgs.nixlore.dev>
In-Reply-To: <400878@nixpkgs.nixlore.dev>
References: <400878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400878#discussion_r2344053342
X-GitHub-Login: rawkode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/goldwarden.nix b/nixos/modules/programs/goldwarden.nix
> @@ -32,11 +25,9 @@ in
> [...]
>  
> -      extraInit = lib.mkIf cfg.useSshAgent ''
> -        if [ -z "$SSH_AUTH_SOCK" -a -n "$HOME" ]; then
> -          export SSH_AUTH_SOCK="$HOME/.goldwarden-ssh-agent.sock"
> -        fi
> -      '';
> +      variables.SSH_AUTH_SOCK = builtins.addErrorContext "while setting SSH_AUTH_SOCK, did you enable another agent already?" (
> +        lib.optionalString cfg.useSshAgent (lib.mkDefault "$HOME/.goldwarden-ssh-agent.sock")

Edge-case where users have Goldwarden enabled but not its ssh-agent, would result in SSH_AUTH_SOCK empty string value?
