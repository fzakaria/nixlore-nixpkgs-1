From: "SamLukeYes" <SamLukeYes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Earlyoom doesn't work
Date: Wed, 01 May 2024 14:28:12 +0000
Message-ID: <307170.c2088546072@nixpkgs.nixlore.dev>
In-Reply-To: <307170@nixpkgs.nixlore.dev>
References: <307170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/307170#issuecomment-2088546072
X-GitHub-Login: SamLukeYes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems this issue is related to xanmod kernel. Switched to the default kernel and the issue is gone.

However, the following test doesn't reproduce the issue :confused:
```nix
{ nixpkgs ? <nixpkgs> }:

let
  pkgs = import nixpkgs {};
in
pkgs.testers.runNixOSTest {
  name = "earlyoom";

  nodes.machine = {
    boot.kernelPackages = pkgs.linuxPackages_xanmod;
    services.earlyoom = {
      enable = true;
    };
    zramSwap.enable = true;
  };

  testScript = ''
    cmd = "tail /dev/zero"
    machine.wait_for_unit("earlyoom.service")
    machine.execute(cmd, timeout = 30)
    machine.succeed(f"journalctl -u earlyoom.service | grep '{cmd}'")
  '';
}
```
