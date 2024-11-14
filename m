From: "ThinkChaos" <ThinkChaos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/acme: Refactor setup process
Date: Thu, 14 Nov 2024 00:16:59 +0000
Message-ID: <355087.rc1841351707@nixpkgs.nixlore.dev>
In-Reply-To: <355087.rc1837390530@nixpkgs.nixlore.dev>
References: <355087@nixpkgs.nixlore.dev> <355087.rc1837390530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355087#discussion_r1841351707
X-GitHub-Login: ThinkChaos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/acme/default.nix b/nixos/modules/security/acme/default.nix
> @@ -142,43 +120,72 @@ let
> [...]
> +    script = ''
> +      ${lib.optionalString cfg.defaults.enableDebugLogs "set -x"}
> +      set -euo pipefail
> +    '';
>      serviceConfig = commonServiceConfig // {
> +      # This script runs with elevated privileges, denoted by the +
> +      # ExecStartPre is used instead of ExecStart so that the `script` continues to work.
> +      ExecStartPre = "+" + privilegedSetupScript + "/bin/acme-setup-privileged";

I don't have a great answer, I mostly pick this stuff up by reading random modules when I need to see what they're doing. That happens often enough I learn things.  
Besides that searching keywords in [Noogle](https://noogle.dev/) can help but it's hard to know if you're missing the right keyword, or if there's no helper that matches your need.
