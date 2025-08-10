From: "jhol" <jhol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/linkwarden: init module, linkwarden: init at 2.13.0
Date: Sun, 10 Aug 2025 05:50:14 +0000
Message-ID: <347353.c3172390855@nixpkgs.nixlore.dev>
In-Reply-To: <347353@nixpkgs.nixlore.dev>
References: <347353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347353#issuecomment-3172390855
X-GitHub-Login: jhol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just retested the module on my machine. In my setup, secrets are stored in sops-nix, and I use Authelia for OIDC. The module seems to be working perfectly!

```
services.linkwarden = {
  enable = true;

  environment = {
    NEXT_PUBLIC_AUTHELIA_ENABLED = "true";
    NEXTAUTH_URL = "https://linkwarden.${publicDomain}/api/v1/auth";
    AUTHELIA_WELLKNOWN_URL = "https://authelia.${publicDomain}/.well-known/openid-configuration";
    AUTHELIA_CLIENT_ID = oidc_clients.linkwarden.client_id;
    AUTHELIA_CLIENT_SECRET = oidc_clients.linkwarden.secret_password;
  };

  secretFiles = {
    POSTGRES_PASSWORD = config.sops.secrets."linkwarden/postgres_password".path;
    NEXTAUTH_SECRET = config.sops.secrets."linkwarden/nextauth_secret".path;
  };
};
```
