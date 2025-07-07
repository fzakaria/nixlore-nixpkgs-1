From: "evlli" <evlli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ssh: use override priorities to set SSH_AUTH_SOCK
Date: Mon, 07 Jul 2025 06:16:31 +0000
Message-ID: <400878.rc2189071259@nixpkgs.nixlore.dev>
In-Reply-To: <400878.rc2116711961@nixpkgs.nixlore.dev>
References: <400878@nixpkgs.nixlore.dev> <400878.rc2116711961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400878#discussion_r2189071259
X-GitHub-Login: evlli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/gnupg.nix b/nixos/modules/programs/gnupg.nix
> @@ -226,17 +226,10 @@ in
> [...]
> -    assertions = [
> -      {
> -        assertion = cfg.agent.enableSSHSupport -> !config.programs.ssh.startAgent;
> -        message = "You can't use ssh-agent and GnuPG agent with SSH support enabled at the same time!";
> -      }
> -    ];
> +    environment.variables.SSH_AUTH_SOCK = lib.mkIf cfg.agent.enableSSHSupport (
> +      builtins.addErrorContext "while setting SSH_AUTH_SOCK, did you enable another agent already?" (

I don't understand why this would be an issue.

The point of this is to catch the conflict early during eval.

Unless your lazy eval works way different than mine, the 2 conflicting variable definitions will always throw an error before assertions are run.

2 conflicting variable definitions is all this is meant to catch - if you `mkForce` one of them, then it will - and it should - let you do that.

the error context only matters in this specific case, if the error is caused in a different way, it is not relevant for all I know.
