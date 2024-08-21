From: "AidanRB" <AidanRB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/syncthing: Can't declare devices in nixos config unless overrideDevice is false
Date: Wed, 21 Aug 2024 15:50:18 +0000
Message-ID: <326704.c2302421574@nixpkgs.nixlore.dev>
In-Reply-To: <326704@nixpkgs.nixlore.dev>
References: <326704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/326704#issuecomment-2302421574
X-GitHub-Login: AidanRB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm having this issue as well. Two machines with basically identical configuration, here is one:

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.37, NixOS, 24.11 (Vicuna), 24.11pre668759.8a3354191c0d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - channels(aidan): `"home-manager"`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```nix
    syncthing = {
      enable = true;
      openDefaultPorts = true;
      settings = {
        options.relaysEnabled = false;
        folders.mariabackup = {
          path = "/backup/mariabackup";
          type = "sendonly";
          devices = [ "machine2" ];
        };

        devices.machine2 = {
          addresses = [ "tcp://address.for.machine2" ];
          id = "O73QLPW-machine2-id";
        };
      };
    };
```

In journalctl:
```
Connection from O73QLPW-machine2-id at address.for.machine1:22000 (tcp-server) rejected: unknown device
Established secure connection to O73QLPW at address.for.machine2:22000-address.for.machine1:22000/tcp-client/TLS1.3-...
Device O73QLPW client is "syncthing v1.27.9" named "" ...
Lost primary connection to O73QLPW at ... : reading length: EOF (0 remain)
Connection to O73QLPW at ... closed: reading length: EOF
Connection from O73QLPW-machine2-id ... rejected: unknown device
```
