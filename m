From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: add plainRedirectExtraConfig
Date: Wed, 09 Apr 2025 15:21:27 +0000
Message-ID: <340170.c2790097885@nixpkgs.nixlore.dev>
In-Reply-To: <340170@nixpkgs.nixlore.dev>
References: <340170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340170#issuecomment-2790097885
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sorry, I don't understand.

Example config:
```
    virtualHosts."example.com" = {
      quic = true;
      onlySSL = false;
      forceSSL = true;
      enableACME = true;
      extraConfig = ''
        error_log /var/log/nginx/example.com_error.log;
        access_log /var/log/nginx/example.com_access.log;
      '';
      extraConfigForceSSL = ''
        error_log /var/log/nginx/example.com_error.log;
        access_log /var/log/nginx/example.com_access.log;
      '';
    };
```
