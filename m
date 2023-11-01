From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: fix make unit failed when unit too large
Date: Wed, 01 Nov 2023 09:51:36 +0000
Message-ID: <263555.c1788686716@nixpkgs.nixlore.dev>
In-Reply-To: <263555@nixpkgs.nixlore.dev>
References: <263555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263555#issuecomment-1788686716
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did this change change the API people should write unit files? After this change the following module started failing the build for me:

```nix
{ pkgs, ... }:
{
  config = {
    systemd.packages = [ pkgs.dwarffs ];
    system.fsPackages = [ pkgs.dwarffs ];
    systemd.units."run-dwarffs.automount".wantedBy = [ "multi-user.target" ];
    environment.variables.NIX_DEBUG_INFO_DIRS = [ "/run/dwarffs" ];
    systemd.tmpfiles.rules = [ "d /var/cache/dwarffs 0755 dwarffs dwarffs 7d" ];

    users.users.dwarffs =
      { description = "Debug symbols file system daemon user";
        group = "dwarffs";
        isSystemUser = true;
      };

    users.groups.dwarffs = {};
  };
}
```

Fails as:

```
error: builder for '/nix/store/yylgymhg3x6q9fxgrb8m4rlxy2jqbxd3-unit-run-dwarffs.automount.drv' failed with exit code 1;
       last 1 log lines:
       > mv: cannot stat '': No such file or directory
       For full logs, run 'nix log /nix/store/yylgymhg3x6q9fxgrb8m4rlxy2jqbxd3-unit-run-dwarffs.automount.drv'.
```

Is it a problem in the module or in this change? How should I adapt it?
