From: "brianmay" <brianmay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Module Request: nixos/mythtv
Date: Fri, 18 Apr 2025 03:46:35 +0000
Message-ID: <382357.c2814470426@nixpkgs.nixlore.dev>
In-Reply-To: <382357@nixpkgs.nixlore.dev>
References: <382357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/382357#issuecomment-2814470426
X-GitHub-Login: brianmay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is my latest (non-module) config:
```
{
  config,
  pkgs,
  ...
}:
{
  imports = [ xxx  ];
  systemd.network.enable = true;
  systemd.network.networks."10-wan" = {
    # match the interface by name
    matchConfig.Name = "eno1";
    address = [
      "192.168.xx.7/24"
      "2001:xxx::7/64"
    ];
    routes = [
      # create default routes for both IPv6 and IPv4
      { Gateway = "2001:xxx::1"; }
      { Gateway = "192.168.xx.1"; }
    ];
    networkConfig = {
      LinkLocalAddressing = false;
      IPv6AcceptRA = false;
    };
    # make the routes on this interface a dependency for network-online.target
    linkConfig.RequiredForOnline = "routable";
  };

  networking = {
    hostName = "xxxx";
    useDHCP = false;
    domain = "xxxxx";
  };

  # Bootloader.
  boot.loader.grub.enable = true;
  boot.loader.grub.device = "/dev/sda";
  boot.loader.grub.useOSProber = true;

  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = pkgs.stdenv.isx86_64;
    pulse.enable = true;
    # If you want to use JACK applications, uncomment this
    #jack.enable = true;

    wireplumber.extraConfig.audio = {
      "monitor.alsa.rules" = [
        {
          matches = [
            {
              "node.name" = "alsa_card.pci-0000_00_1b.0";
            }
          ];
          actions = {
            update-props = {
              "device.profile" = "output:hdmi-stereo";
            };
          };
        }
      ];
    };

  };

  ##################
  # Shared mythtv
  ##################
  environment.systemPackages = [
    pkgs.mythtv
    pkgs.libhdhomerun
  ];

  networking.firewall.allowedTCPPorts = [
    3306
    6543
    6544
    6546
  ];
  # see https://github.com/NixOS/nixpkgs/issues/223177
  networking.firewall.extraCommands = "iptables -I nixos-fw -p udp --sport 65001 -j nixos-fw-accept"; # libhdhomerun

  services.mysql = {
    enable = true;
    package = pkgs.mariadb_114;
    initialScript = pkgs.writeTextFile {
      name = "script.sql";
      text = ''
        CREATE DATABASE IF NOT EXISTS mythconverg;
        CREATE USER IF NOT EXISTS 'mythtv'@'localhost' IDENTIFIED by 'mythtv';
        CREATE USER IF NOT EXISTS 'mythtv'@'%' IDENTIFIED by 'mythtv';
        GRANT ALL ON mythconverg.* TO mythtv@localhost;
        ALTER DATABASE mythconverg DEFAULT CHARACTER SET utf8 COLLATE utf8_general_ci;
      '';
    };
  };

  users.groups.mythtv = { };

  ##################
  # mythtv backend
  ##################
  users.users.mythtv-backend = {
    isNormalUser = true;
    group = "mythtv";
  };

  # age.secrets.mythtv = {
  #   file = ../../secrets/mythtv.age;
  #   owner = "mythtv-frontend";
  #   group = "mythtv";
  # };

  # environment.etc."mythtv/config.xml" = {
  #   source = config.age.secrets.mythtv.path;
  #   mode = "0600";
  #   user = "mythtv";
  #   group = "mythtv";
  # };

  systemd.services.mythtv-backend = {
    wantedBy = [ "multi-user.target" ];
    wants = [ "network-online.target" ];
    after = [
      "mysql.service"
      "network-online.target"
    ];
    serviceConfig = {
      Type = "simple";
      User = "mythtv-backend";
      ExecStartPre = "${pkgs.coreutils}/bin/sleep 5";
      ExecStart = "${pkgs.mythtv}/bin/mythbackend";
      Restart = "on-failure";
    };
  };

  ##################
  # mythtv frontend
  ##################
  users.users.mythtv-frontend = {
    isNormalUser = true;
    group = "mythtv";
    extraGroups = [
      "audio"
      "video"
    ];
  };

  services.cage = {
    enable = true;
    user = "mythtv-frontend";
    program = "${pkgs.mythtv}/bin/mythfrontend";
  };

  systemd.services."cage-tty1" = {
    wants = [
      "network-online.target"
      "mythtv-backend.service"
    ];
  };

}
```
Note:

* Probably should update the "mythtv" password in mysql to something better. Do this before attempting to connect the backend or frontend.
* Some parts of the config are specific to my config, IP addresses, wireplumber setup, etc. The wireplumber config was painful to work out, thanks to lack of good examples, poor volume from my HDMI TV's speaker, and noisy neighbor at the time (making me think it wasn't working when it was).
* I do not use declarative config for mythtv in anyway. Much easier I think to configure everything through the mythtv website (backend) and frontend interface. Mythtv is designed in a declarative-config hostile manner with lots of settings in the database.
* I had to use systemd-networkd, otherwise the backend would start too soon and not be able to find the hdhomerun devices, and then fail to record.
* This uses cage. Which is mostly good, but doesn't support screensaver stuff, which might be important if you have an OLED TV and are concerned about burn in. There doesn't seem to be any hurry to fix this - See <https://github.com/cage-kiosk/cage/issues/245>. A while ago I wrote a sway module to be drop in replacement for cage, but haven't used this for a while: <https://github.com/brianmay/robotica-rust/commit/vovostoyowwysokluppvsmwpzrnszllt>.
* Last time I used mythtv + screensaver + wayland, mythtv didn't correctly disable the screensaver when playing videos. This was particularly an issue when controlling mythtv via TCP remote control connection. I ended up switching to X-Windows instead as a result. Hopefully that is fixed now, but I can't verify this. If it is still a problem, then some sort of X-Windows setup might be better.
* I have had problems with the frontend timing out sometimes and not connecting to the backend, because the backend didn't start fast enough. Hopefully I have fixed that now. Fingers crossed.
* I had to update one of the frontend settings by hand, in order to allow frontend remote control connections from other networks:
```console
[root@minithink:~]# mariadb mythconverg
Reading table information for completion of table and column names
You can turn off this feature to get a quicker startup with -A

Welcome to the MariaDB monitor.  Commands end with ; or \g.
Your MariaDB connection id is 28
Server version: 11.4.5-MariaDB MariaDB Server

Copyright (c) 2000, 2018, Oracle, MariaDB Corporation Ab and others.

Type 'help;' or '\h' for help. Type '\c' to clear the current input statement.

MariaDB [mythconverg]> update settings SET data=1  WHERE value = "allowconnfromall" and hostname="minithink";
```
* The mythtv docs also recommend installing timezones. This cannot be done decoratively - see <https://github.com/NixOS/nixpkgs/issues/30727>, and needs to be run manually whenever the timezones change.
```console
[root@minithink:~]# # mysql_tzinfo_to_sql "$TZDIR" | mysql  mysql
```
If anybody wants to do so, this should be enough to start creating a module. Not really convinced it is worth it though...
