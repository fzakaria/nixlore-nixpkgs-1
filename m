From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/caddy: secure admin API
Date: Tue, 08 Jul 2025 20:25:08 +0000
Message-ID: <389055.rc2193381940@nixpkgs.nixlore.dev>
In-Reply-To: <389055.rc2193337818@nixpkgs.nixlore.dev>
References: <389055@nixpkgs.nixlore.dev> <389055.rc2193337818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389055#discussion_r2193381940
X-GitHub-Login: stepbrobd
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

I think going this way would make it a bit weird. What's the behavior if user set it to `true`? Do we throw an error?

IMHO the current version faithfully translate the actual Caddyfile config option and users can just read the official docs and set it to an http endpoint, socket, turn it off or something more advanced.

I agree with your wording suggestions, will address them together once we reach consensus on this
