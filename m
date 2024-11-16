From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/acme: Refactor setup process
Date: Sat, 16 Nov 2024 20:38:26 +0000
Message-ID: <355087.rc1845235386@nixpkgs.nixlore.dev>
In-Reply-To: <355087.rc1837390530@nixpkgs.nixlore.dev>
References: <355087@nixpkgs.nixlore.dev> <355087.rc1837390530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355087#discussion_r1845235386
X-GitHub-Login: m1cr0man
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

Wow I never knew about Noogle, thank you for showing me that!
