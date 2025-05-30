From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ssh: use override priorities to set SSH_AUTH_SOCK
Date: Fri, 30 May 2025 21:54:35 +0000
Message-ID: <400878.rc2116711961@nixpkgs.nixlore.dev>
In-Reply-To: <400878.patch.66c55f9e256b@nixpkgs.nixlore.dev>
References: <400878@nixpkgs.nixlore.dev> <400878.patch.66c55f9e256b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400878#discussion_r2116711961
X-GitHub-Login: MattSturgeon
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

> i have removed the asserts in favor of `addErrorContext` to provide extra information in case of conflict. I belive this is the best solution.

Is this tested in practice?

Whether or not this is useful depends on _how_ the anticipated error occurs.

If the expression wrapped by this `addErrorContext` throws or errors, then you'll see this context.

However, if the expression doesn't fail and instead some _other_ expression that _reads_ this value fails because of it, then you won't see this context.

E.g. if the `assertions` option is used elsewhere to check this value or a related value, then you wouldn't see context when that assertion definition is triggered.

To oversimplify, the whole point of the assertions option is to delay evaluating the assertions until everything else has finished evaluating.
