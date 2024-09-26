From: "savyajha" <savyajha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/privatebin: init module & privatebin: init at 1.7.4
Date: Thu, 26 Sep 2024 18:22:37 +0000
Message-ID: <344014.c2377642660@nixpkgs.nixlore.dev>
In-Reply-To: <344014@nixpkgs.nixlore.dev>
References: <344014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344014#issuecomment-2377642660
X-GitHub-Login: savyajha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Izorkin At that point you're better off not using the module and putting the package in your nginx unit configuration itself. For example, while I use the php-fpm based module myself, I use caddy and put the following in my config:
```nix
services.caddy = {
  enable = true;
  virtualHosts."<domain name>" = {
    extraConfig = ''
      @privatebin_allow {
        not method HEAD GET
      }

      handle @privatebin_allow {
        basicauth * bcrypt home {
          <redacted>
        }

      root * ${config.services.privatebin.package}
      encode zstd gzip
      php_fastcgi "unix/${config.services.phpfpm.pools.privatebin.socket}"
      file_server
    '';
  };
};
```
This allows me to use caddy directly. If you wish to use nginx unit I suggest you do the same and merely point it at the package location using `${config.services.privatebin.package}`.

The module merely allows for a one-click use of recommended nignx settings for convenience. It does not allow for easy use of any other web server (like nginx unit or apache) If you don't want those, I think crafting your nginx settings yourself would be the best.

Edit: You can also use `services.privatebin.settings` to add any settings you want to privatebin, though that would enable php-fpm. Since nixos is opinionated that way, I think you would have to craft your own module to use privatebin or any other php application with nginx unit or frankenphp.
