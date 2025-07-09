From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: move phpPackage default into option
Date: Wed, 09 Jul 2025 16:14:36 +0000
Message-ID: <423792.c3053251113@nixpkgs.nixlore.dev>
In-Reply-To: <423792@nixpkgs.nixlore.dev>
References: <423792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423792#issuecomment-3053251113
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am overwriting the extensions and only using explicitly all the extensions I need and then set that option, so I cannot use it 😅 

```nix
      # could be php84 instead of php83
      # https://docs.nextcloud.com/server/31/admin_manual/installation/php_configuration.html#php-ini-configuration-notes
      phpPackage = let
        # pkg = options.services.nextcloud.phpPackage.default;
        pkg = pkgs.php84;
      in pkg.withExtensions ({ enabled, all }: with all; [
        # https://docs.nextcloud.com/server/stable/admin_manual/installation/php_configuration.html#php-modules
        # see https://github.com/nextcloud/documentation/commits/master/admin_manual/installation/php_configuration.rst for changes
        # Also see the nixos nextcloud module. Things from there are not duplicated.
        # required
        ctype
        curl
        dom
        fileinfo
        filter
        gd
        mbstring
        openssl
        posix
        session
        simplexml
        xmlreader
        xmlwriter
        zip
        zlib
        # Database connectors
        all."pdo_${config.services.nextcloud.config.dbtype}"
        ldap
        # recommended for specific apps
        exif
        gmp
        sysvsem
        # command line processing
        pcntl
        # admin page
        opcache
      ]);
```
