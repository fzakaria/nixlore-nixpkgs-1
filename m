From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/paperless: add configureNginx option
Date: Sat, 12 Apr 2025 15:43:09 +0000
Message-ID: <385637.rc2040680613@nixpkgs.nixlore.dev>
In-Reply-To: <385637.patch.4de77741a55e@nixpkgs.nixlore.dev>
References: <385637@nixpkgs.nixlore.dev> <385637.patch.4de77741a55e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385637#discussion_r2040680613
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/paperless.nix b/nixos/modules/services/misc/paperless.nix
> @@ -325,6 +325,19 @@ in
> [...]
> +    };
> +
> +    domain = lib.mkOption {
> +      type = lib.types.str;
> +      example = "paperless.example.com";
> +      description = "Domain under which paperless will be available.";
> +    };
> +

\* Only when the nginx option is enabled, please mention that.

Nit: I'd nest this option under `paperless.nginx.{enable,domain}`.

Also, if we're going to have this, shouldn't it set `PAPERLESS_URL` too?
