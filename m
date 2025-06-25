From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/librechat: init module
Date: Wed, 25 Jun 2025 18:29:57 +0000
Message-ID: <412668.rc2167351569@nixpkgs.nixlore.dev>
In-Reply-To: <412668.patch.d7fa95990fd8@nixpkgs.nixlore.dev>
References: <412668@nixpkgs.nixlore.dev> <412668.patch.d7fa95990fd8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412668#discussion_r2167351569
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/librechat.nix b/nixos/modules/services/web-apps/librechat.nix
> @@ -0,0 +1,188 @@
> [...]
> +      {
> +        assertion =
> +          (cfg.env ? CREDS_KEY || cfg.credentials ? CREDS_KEY)
> +          && (cfg.env ? CREDS_IV || cfg.credentials ? CREDS_IV)
> +          && (cfg.env ? JWT_SECRET || cfg.credentials ? JWT_SECRET)
> +          && (cfg.env ? JWT_REFRESH_SECRET || cfg.credentials ? JWT_REFRESH_SECRET)
> +          && (cfg.env ? MONGO_URI || cfg.credentials ? MONGO_URI);
> +        message = "CREDS_KEY, CREDS_IV, JWT_SECRET, JWT_REFRESH_SECRET, and MONGO_URI must all be set in either env or credentials.";

```suggestion
        message = "CREDS_KEY, CREDS_IV, JWT_SECRET, JWT_REFRESH_SECRET, and MONGO_URI must be defined in credentials and point to locations of files on the host, or defined in env with literal values but they will be saved within the nix store.";
```

env shouldn't be the first suggestion to discourage it. Also mention of literal secrets going into the nix store.

Having checks in credentials like this is handy to ensure all secrets are set but it can also be a bit more tedious than one `.env` style secret file with all the env vars and secrets defined
