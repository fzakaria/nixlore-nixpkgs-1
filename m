From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pangolin: init
Date: Sat, 14 Jun 2025 15:48:04 +0000
Message-ID: <416148.rc2147007178@nixpkgs.nixlore.dev>
In-Reply-To: <416148.rc2142838499@nixpkgs.nixlore.dev>
References: <416148@nixpkgs.nixlore.dev> <416148.rc2142838499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416148#discussion_r2147007178
X-GitHub-Login: jackrosenberg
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

fixed by using the env_vars pangolin provides with EnvironmentFile
