From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pangolin: init
Date: Wed, 23 Jul 2025 13:00:40 +0000
Message-ID: <416148.rc2225532059@nixpkgs.nixlore.dev>
In-Reply-To: <416148.rc2223940165@nixpkgs.nixlore.dev>
References: <416148@nixpkgs.nixlore.dev> <416148.rc2223940165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416148#discussion_r2225532059
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/pangolin.nix b/nixos/modules/services/networking/pangolin.nix
> @@ -0,0 +1,593 @@
> [...]
> +    };
> +    rate_limits.global = {
> +      window_minutes = 1;
> +      max_requests = 500;
> +    };
> +    users.server_admin = {
> +      email = cfg.letsEncryptEmail;
> +      password = "Password123!"; # this is a dummy password and is overwritten by the environment variable USERS_SERVERADMIN_PASSWORD declared in pangolinEnvironmentFile

Yes, but the creation of the file is ensured by the assertion, and in the file description is explained in detail what's expected, so at that point it's user error if you ask me. This is luckily all resolved in 1.5 & up, where user creation happens via the dashboard and can't happen through the `config.yml`.
