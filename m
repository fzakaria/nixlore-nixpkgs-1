From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Canaille: Web frontend not configurable, CLI crashes
Date: Mon, 17 Feb 2025 11:51:05 +0000
Message-ID: <377713.c2662890327@nixpkgs.nixlore.dev>
In-Reply-To: <377713@nixpkgs.nixlore.dev>
References: <377713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/377713#issuecomment-2662890327
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh I understand! That looks more like a user interface issue that needs to be fixed. Canaille isn't really supposed to be run like this. This way it lacks the optional dependencies for the frontend, oidc integration, ldap integration and postgresql support. It also doesn't know how it's configured and where secrets are stored.

The way you use the Canaille CLI is by using the NixOS module and then drop into the `canaille` user and run it. See my setup here:

```nix
{
  config,
  lib,
  pkgs,
  ...
}:
{

  services.canaille = {
    enable = true;
    secretKeyFile = "/var/lib/canaille/secret-key";
    # smtpPasswordFile = pkgs.writeText "smtp-pass" "notasecretpassword";
    settings = {
      SERVER_NAME = "canaille.erictapen.name";
      DEBUG = true;
      CANAILLE_SMTP = {
        HOST = "mail.erictapen.name";
        PORT = 587;
        TLS = true;
        LOGIN = "canaille@erictapen.name";
        FROM_ADDR = "canaille@erictapen.name";
      };
    };
  };

}
```
