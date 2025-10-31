From: "kraftnix" <kraftnix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: add extraSecrets option
Date: Fri, 31 Oct 2025 18:07:31 +0000
Message-ID: <394136.c3474244385@nixpkgs.nixlore.dev>
In-Reply-To: <394136@nixpkgs.nixlore.dev>
References: <394136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394136#issuecomment-3474244385
X-GitHub-Login: kraftnix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not against this, however I'm not sure how the example you gave works. I also use `user_oidc`, but I don't see a way to configure the secret like you did

Apologies, I actually am using `nextcloud-oidc-login` to integrate OIDC support with nextcloud. It can be fully configured by options within `config.php`.

Example config (minified) for `nextcloud-oidc-login`
```nix
services.nextcloud.settings = {
  oidc_login_provider_url = "...";
  oidc_login_client_id = "nextcloud";
  ...
};
services.nextcloud.extraSecrets = {
  oidc_login_client_secret = "/run/agenix/nextcloud_oidc_secret";
};
```

> Which means another thing we'd potentially need a migration path for if we need to change something around here and the downside still stands, confusing people on what to do.

Wouldn't this already be the case for similar secret options like `config.dbpassFile`, `config.objectstore.s3.secretFile`, `config.objectstore.s3.sseCKeyFile`?

This option uses the exact same method of reading from a secret file into config as all those above options.
