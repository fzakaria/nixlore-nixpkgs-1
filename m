From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pangolin: init
Date: Thu, 12 Jun 2025 13:58:46 +0000
Message-ID: <416148.rc2142838499@nixpkgs.nixlore.dev>
In-Reply-To: <416148.patch.35a25c4bd2a3@nixpkgs.nixlore.dev>
References: <416148@nixpkgs.nixlore.dev> <416148.patch.35a25c4bd2a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416148#discussion_r2142838499
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/pangolin.nix b/nixos/modules/services/networking/pangolin.nix
> @@ -0,0 +1,362 @@
> [...]
> +    };
> +    rate_limits.global = {
> +      window_minutes = 1;
> +      max_requests = 500;
> +    };
> +    users.server_admin = {
> +      email = cfg.letsEncryptEmail;
> +      password = "Password123!";

This cannot be included in the module. The password needs to be loaded from an out-of-tree file.

If Pangolin supports loading secrets through environment variables or files, then it'd be easy to remove this from `settings`. If not, you'd need to do something like the `services.forgejo.secrets` option and add the passwords to the configuration file during runtime.
