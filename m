From: "kraftnix" <kraftnix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: add extraSecrets option
Date: Thu, 24 Jul 2025 21:52:20 +0000
Message-ID: <394136.c3115087000@nixpkgs.nixlore.dev>
In-Reply-To: <394136@nixpkgs.nixlore.dev>
References: <394136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394136#issuecomment-3115087000
X-GitHub-Login: kraftnix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did mean `config.php`, sorry.

Currently the supported mechanism for using secrets in the `config.php` is via the `secretFile` option, which exposes secrets via providing a single JSON file containing secrets in the same form as `services.nextcloud.config`.

This isn't a great fit for shared secrets when using a secrets management layer like agenix, as rather than having a single secret file which can be accessed by both an IdP and nextcloud (so the secrets are always kept in sync), the shared secret must be updated in two locations due to `secretFile` being only a single (JSON) file.

We already see other "hardcoded" uses of the `nix_read_secret` php function and secrets being provided to runtime services with `dbpassFile`, and even for S3 credentials with `config.objectstore.s3.secretFile` and `config.objectstore.s3.sseCKeyFile` which allows users to optionally set s3 credentials specifically, and have all runtime services which require credentials (entries in `runtimeSystemdCredentials`) to have access to the secrets.

The suggested `extraSecrets` option would allow users to set credentials like in `secretFile`, but instead of a JSON containing all secrets to be read from a single JSON file, they can provide an attribute set of nextcloud setting options -> files containing the secret. i.e.

```nix
services.nexcloud.extraSecrets.oidc_login_client_secret = "/run/secrets/nextcloud_oidc_secret";
```

This makes setting secrets more composable since individual secrets can be added, removed or changed without modifying a JSON secret file. It also makes it easier to keep secrets in sync for specific shared secrets (this example being a shared OIDC Client Secret.
