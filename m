From: "simaotwx" <simaotwx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd: missing systemd-sysupdated service
Date: Fri, 27 Jun 2025 16:18:12 +0000
Message-ID: <420485.c3013608309@nixpkgs.nixlore.dev>
In-Reply-To: <420485@nixpkgs.nixlore.dev>
References: <420485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/420485#issuecomment-3013608309
X-GitHub-Login: simaotwx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found a workaround:

```nix
{ config, pkgs, lib, ... }:
let
  systemdSysupdated = pkgs.systemd.overrideAttrs (old: {
    pname      = "systemd-sysupdated";
    mesonFlags = (old.mesonFlags or [])
                ++ [ (lib.mesonEnable "sysupdated" true) ];
  });
in
{
  systemd.sysupdate.enable = true;
  systemd.services.systemd-sysupdated = {
    aliases     = [ "dbus-org.freedesktop.sysupdate1.service" ];
    serviceConfig = {
      Type      = "dbus";
      BusName   = "org.freedesktop.sysupdate1";
      ExecStart = "${systemdSysupdated}/lib/systemd/systemd-sysupdated";

      KillMode                 = "mixed";
      CapabilityBoundingSet    = "CAP_CHOWN CAP_FOWNER CAP_FSETID CAP_MKNOD "
                                + "CAP_SETFCAP CAP_SYS_ADMIN CAP_SETPCAP "
                                + "CAP_DAC_OVERRIDE CAP_LINUX_IMMUTABLE";
      NoNewPrivileges          = true;
      MemoryDenyWriteExecute   = true;
      ProtectHostname          = true;
      RestrictRealtime         = true;
      RestrictNamespaces       = "net mnt";
      RestrictAddressFamilies  = "AF_UNIX AF_INET AF_INET6";
      SystemCallFilter         = "@system-service @mount";
      SystemCallErrorNumber    = "EPERM";
      SystemCallArchitectures  = "native";
      LockPersonality          = true;
      WatchdogSec              = "3min";
    };
  };

  services.dbus.packages   = [ systemdSysupdated ];
  environment.etc."polkit-1/actions/org.freedesktop.sysupdate1.policy".source =
    "${systemdSysupdated}/share/polkit-1/actions/org.freedesktop.sysupdate1.policy";
}
```

This can be used as a reference for implementing it in nixpkgs.
