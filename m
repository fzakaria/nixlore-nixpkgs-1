From: "TheRealGramdalf" <TheRealGramdalf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/caddy: secure admin API
Date: Tue, 08 Jul 2025 23:59:29 +0000
Message-ID: <389055.rc2193644504@nixpkgs.nixlore.dev>
In-Reply-To: <389055.rc2193337818@nixpkgs.nixlore.dev>
References: <389055@nixpkgs.nixlore.dev> <389055.rc2193337818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389055#discussion_r2193644504
X-GitHub-Login: TheRealGramdalf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/caddy/default.nix b/nixos/modules/services/web-servers/caddy/default.nix
> @@ -84,6 +85,29 @@ in
> [...]
> +      type = with types; either str lines;
> +      description = ''
> +        Administration endpoint which can be accessed via HTTP using a REST API.
> +
> +        ::: {.note}
> +        If left as the default value, the admin endpoint will be set to a
> +        unix socket named `admin.sock` located at Caddy's data directory.
> +        The value can be set to the string "off" to disable the admin endpoint,

If that's how it works in caddyfile then that's not a problem - I was mostly thinking to keep it consistent with other nixos modules if it was special behaviour not part of a standard caddyfile.
