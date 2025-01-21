From: "pathob" <pathob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/authentik: init
Date: Tue, 21 Jan 2025 16:04:13 +0000
Message-ID: <375509.rc1923994768@nixpkgs.nixlore.dev>
In-Reply-To: <375509.rc1923654289@nixpkgs.nixlore.dev>
References: <375509@nixpkgs.nixlore.dev> <375509.rc1923654289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375509#discussion_r1923994768
X-GitHub-Login: pathob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/authentik.nix b/nixos/modules/services/web-apps/authentik.nix
> @@ -0,0 +1,579 @@
> [...]
> +    // lib.optionalAttrs (cfg.bootstrap.email != null) {
> +      AUTHENTIK_BOOTSTRAP_EMAIL = cfg.bootstrap.email;
> +    }
> +    # Extra environment variables:
> +    // cfg.extraEnv;
> +
> +  defaultServiceConfig = {
> +    User = cfg.user;

Hi @drupol, thanks for reviewing. I'm not an expert and I couldn't find any other service with a local database using `DynamicUser`, so I also wouldn't know how to implement this. So I guess no?
