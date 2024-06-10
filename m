From: "eyJhb" <eyJhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nextcloud installation is broken after update to latest unstable
Date: Mon, 10 Jun 2024 08:56:37 +0000
Message-ID: <294588.c2157755171@nixpkgs.nixlore.dev>
In-Reply-To: <294588@nixpkgs.nixlore.dev>
References: <294588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/294588#issuecomment-2157755171
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Revision: b3b2b28c1daa04fe2ae47c21bb76fd226eac4ca1

Config:

```nix
{ config, lib, pkgs, ... }:

let
  pkgsImaginary = pkgs.callPackage ./pkgs/imaginary.nix {};
  imaginaryPort = 8088;
in {
  # enable redis
  services.redis.servers.nextcloud = {
    enable = true;
    unixSocketPerm = 770;
    requirePassFile = toString config.secrets.files.redisPassword.file;
  };

  services.phpfpm.pools.nextcloud.phpOptions = ''
    memory_limit = 32768M
  '';

  services.nextcloud = {
    enable = true;
    hostName = "nextcloud.super-secret-domain.you-will-never-know";
    package = pkgs.nextcloud27;

    maxUploadSize = "8G";

    # security
    # enableBrokenCiphersForSSE = false;

    # use backup dir for any data
    datadir = "/media/nextcloud";

    # generate links with https
    https = true;

    # load redis module
    caching = {
      redis = true;
      apcu = true;
    };

    # autoupdate apps + when to do it
    autoUpdateApps.enable = true;
    autoUpdateApps.startAt = "05:00:00";

    # database
    database.createLocally = true;

    config = {
      # Nextcloud PostegreSQL database configuration, recommended over using SQLite
      dbtype = "pgsql";

      # setup a administration user
      adminuser = "admin";
      adminpassFile = toString config.secrets.files.ncAdminPassword.file;
    };

    secretFile = toString config.secrets.files.ncSecretFile.file;
    extraOptions = {
      "filelocking.enabled" = true;
      "memcache.local" = "\\OC\\Memcache\\APCu";
      "memcache.distributed" = "\\OC\\Memcache\\Redis";
      "memcache.locking" = "\\OC\\Memcache\\Redis";
      redis = {
        host = config.services.redis.servers.nextcloud.unixSocket;
        port = 0;
        dbindex = 0;
        timeout = 1;
      };

      # set default region, so it will stop complaining
      "default_phone_region" = "DK";

      # previews with imaginary
      enabledPreviewProviders = [
        "OC\\Preview\\MP3"
        "OC\\Preview\\TXT"
        "OC\\Preview\\MarkDown"
        "OC\\Preview\\OpenDocument"
        "OC\\Preview\\Krita"
        "OC\\Preview\\Imaginary"
      ];
      preview_imaginary_url = "http://localhost:${toString imaginaryPort}/";
    };

    poolSettings = lib.mkOptionDefault {
      "pm.max_children" = lib.mkForce "400";
      "pm.start_servers" = lib.mkForce "100";
      "pm.min_spare_servers" = lib.mkForce "100";
      "pm.max_spare_servers" = lib.mkForce "300";
    };

    phpOptions = lib.mkOptionDefault {
      "opcache.enable" = "1";
      "opcache.save_comments" = "1";
      "opcache.revalidate_freq" = lib.mkForce "0";
      "opcache.memory_consumption" = lib.mkForce "1024";
      "opcache.interned_strings_buffer" = lib.mkForce "512";
    };
  };

  # enable SSL on nextcloud
  services.nginx.virtualHosts."${config.services.nextcloud.hostName}" = {
    forceSSL = true;
    enableACME = true;
  };

  # setup a system user to ensure static UID/GID
  users = {
    users.nextcloud = {
      uid = 1001;
      isSystemUser = true;
    };
    groups = {
      redis-nextcloud = {
        members = [ "nextcloud" ];
        gid = 991;
      };

      nextcloud = {
        gid = 997;
        members = [ "nextcloud" ];
      };
    };
  };

  # imaginary service
  systemd.services.imaginary = {
    description = "Imaginary image service";

    wantedBy = [ "multi-user.target" ];
    after = [ "network.target" ];

    restartIfChanged = true;

    serviceConfig = {
      # Group = config.users.groups.nextcloud.name;
      ExecStart = "${pkgsImaginary}/bin/imaginary -a localhost -p ${toString imaginaryPort} -enable-url-source -return-size";
      Restart = "always";
    };
  };

  # ensure that our state is kept
  environment.persistence.root.directories = [
    config.services.redis.servers.nextcloud.settings.dir
    config.services.nextcloud.home
  ];
}
```

I don't think there is anything in particular special about my configs, but I do use nixus for deploying my systems.


I'm very unsure how to check if systemd-tmpfiles is running correctly. I couldn't see anything in journalctl, and all the logs were purged it seemed.
