From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postsrsd: 1.12 -> 2.0.10 + corresponding service changes
Date: Sat, 12 Apr 2025 21:46:16 +0000
Message-ID: <397316.rc2040747385@nixpkgs.nixlore.dev>
In-Reply-To: <397316.rc2040689836@nixpkgs.nixlore.dev>
References: <397316@nixpkgs.nixlore.dev> <397316.rc2040689836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397316#discussion_r2040747385
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/postsrsd.nix b/nixos/modules/services/mail/postsrsd.nix
> @@ -107,29 +90,42 @@ in
> [...]
> +          install -m 600 -o ${cfg.user} -g ${cfg.group} <(dd if=/dev/random bs=18 count=1 | base64) "${cfg.secretsFile}"
> +        fi
> +      '';
> +      serviceConfig = {
> +        Type = "oneshot";
> +      };
> +    };
> +

Marking this resolved, as per discussion [here](https://github.com/NixOS/nixpkgs/pull/397316#discussion_r2040689964).
