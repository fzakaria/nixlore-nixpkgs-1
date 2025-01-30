From: "thohlt" <thohlt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/archtika: init at 1.0.1
Date: Thu, 30 Jan 2025 00:12:23 +0000
Message-ID: <365218.rc1934834185@nixpkgs.nixlore.dev>
In-Reply-To: <365218.rc1934328495@nixpkgs.nixlore.dev>
References: <365218@nixpkgs.nixlore.dev> <365218.rc1934328495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365218#discussion_r1934834185
X-GitHub-Login: thohlt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/archtika.nix b/nixos/modules/services/web-apps/archtika.nix
> @@ -0,0 +1,317 @@
> [...]
> +        script =
> +          let
> +            dbUrl =
> +              user:
> +              "postgres://${user}@127.0.0.1:${toString config.services.postgresql.settings.port}/${cfg.databaseName}";
> +          in
> +          ''
> +            JWT_SECRET=$(tr -dc 'A-Za-z0-9' < /dev/urandom | head -c64)

This is correct. There could be an option to allow users to provide their own JWT secret, but I think this approach is much smarter for two reasons:

- It guarantees that a strong secret is always used, which is a random string of 64 characters containing the characters A-Z, a-z, 0-9, and the user does not have to worry about this part
- The default expiration time for access tokens is quite short (12 hours) for security reasons anyway, so it doesn't really matter if the sessions are occasionally invalidated by a service restart

The code could be modified to keep the first generated secret, but I think the rotation is fine.
