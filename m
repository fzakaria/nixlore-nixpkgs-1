From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Add option to help serving Tandoor from a subdirectory
Date: Mon, 23 Oct 2023 05:05:36 +0000
Message-ID: <262857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/262857
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

It is really difficult to serve Tandoor from a subdirectory. Several issues in their tracker mention various hints towards a complete configuration, but none of these seem to be fully compatible with the packages included in NixOS 23.05. To mitigate this it would be helpful if there was a `baseDir` or similar option to set up at least the necessary `extraConfig` (shown below), and ideally with some hints in the help text to set up a web server to actually serve the service successfully from a subdirectory.

## Technical details

After looking through a few issues and trying a few handfuls of permutations of the recommendations, these are the relevant parts of the best I could come up with in `/etc/nixos/configuration.nix`:

```
{
  services = {
    nginx = {
      enable = true;
      recommendedGzipSettings = true;
      recommendedOptimisation = true;
      recommendedProxySettings = true;
      recommendedTlsSettings = true;
      virtualHosts."${config.networking.fqdn}" = {
        forceSSL = true;
        locations = {
          "${config.services.tandoor-recipes.extraConfig.SCRIPT_NAME}" = {
            proxyPass = "http://${config.services.tandoor-recipes.address}:${toString config.services.tandoor-recipes.port}";
            extraConfig = ''
              proxy_set_header Host $host;
              proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
              proxy_set_header X-Script-Name ${config.services.tandoor-recipes.extraConfig.SCRIPT_NAME};
              proxy_cookie_path / ${config.services.tandoor-recipes.extraConfig.SCRIPT_NAME};
            '';
          };
          "${config.services.tandoor-recipes.extraConfig.SCRIPT_NAME}/media/" = {
            alias = "${config.services.tandoor-recipes.package}/lib/tandoor-recipes/mediafiles/";
            extraConfig = ''
              client_max_body_size 16M;
            '';
          };
          "${config.services.tandoor-recipes.extraConfig.SCRIPT_NAME}/static/" = {
            alias = "${config.services.tandoor-recipes.package}/lib/tandoor-recipes/staticfiles/";
            extraConfig = ''
              client_max_body_size 16M;
            '';
          };
        };
        useACMEHost = config.networking.domain;
      };
    };
    tandoor-recipes = {
      address = "127.0.0.1";
      enable = true;
      extraConfig = {
        SCRIPT_NAME = "/tandoor";
        STATIC_URL = "${config.services.tandoor-recipes.extraConfig.SCRIPT_NAME}/static/";
        MEDIA_URL = "${config.services.tandoor-recipes.extraConfig.SCRIPT_NAME}/media/";
      };
    };
  };
}
```

I've not set `proxy_set_header Host $host;` in the above, because that causes all `/tandoor/` requests to return a HTTP 400 error, with nothing showing up in the journal.

This configuration is not sufficient, though, because after logging in the "Create" link goes to `https://[hostname]/new/recipe/`, rather than `https://[hostname]/tandoor/new/recipe/`.

I might look into creating a NixOS test to verify a few things:

- The front page actually loads.
- `/static`files load.
- `/media` files load.
- `/api` URLs load.
- All of the links from the front page start with (something like) `http://${config.networking.fqdn}${config.services.tandoor-recipes.extraConfig.SCRIPT_NAME}`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/262857
