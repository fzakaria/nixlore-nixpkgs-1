From: "mattchrist" <mattchrist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Module Request: nixos/freshrss OIDC support
Date: Sat, 01 Mar 2025 17:00:31 +0000
Message-ID: <386011.c2692319280@nixpkgs.nixlore.dev>
In-Reply-To: <386011@nixpkgs.nixlore.dev>
References: <386011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/386011#issuecomment-2692319280
X-GitHub-Login: mattchrist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm doing OIDC auth for freshrss via the `oauth2-proxy` module. Sharing that part my code here in case someone wants to use that as a starting point for this request (I may at some point, but not imminently).
```nix
    services.oauth2-proxy = {
      enable = true;
      reverseProxy = true;
      setXauthrequest = true;
      email.domains = [ "*" ];
      provider = "oidc";
      cookie.domain = ".domainredacted.local";

      redirectURL = "https://freshrss.domainredacted.local/oauth2/callback";
      oidcIssuerUrl = "https://nextcloud.domainredacted.local";
      # client_id, secret, and cookie secret
      keyFile = config.sops.secrets.oauth2-proxy-keyFile.path;

      nginx = {
        domain = "freshrss.domainredacted.local";
        virtualHosts."freshrss.domainredacted.local" = { };
      };
      extraConfig = {
        code-challenge-method = "S256";
        whitelist-domain = "*.domainredacted.local";
        insecure-oidc-allow-unverified-email = "true";
      };
    };

    services.freshrss = {
      enable = true;
      virtualHost = "freshrss.domainredacted.local";
      database.type = "sqlite";
      authType = "http_auth";
      baseUrl = "https://freshrss.domainredacted.local";
    };

    services.nginx.virtualHosts."freshrss.domainredacted.local" = {
      forceSSL = true;
      useACMEHost = "domainredacted.local";
      listen = lib.mkForce [
        {
          addr = ipv4Addr;
          port = 80;
        }
        { addr = ipv4Addr; port = 443; ssl = true; }
      ];
      locations."~ ^.+?.php(/.*)?$".extraConfig = lib.mkOrder 0 ''
        fastcgi_param REMOTE_USER $user;
      '';
      locations."/oauth2/" = { };
    };
```
