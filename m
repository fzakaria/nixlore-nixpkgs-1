From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/console: console font overriden by later boot process
Date: Sat, 06 Jun 2026 19:59:19 +0000
Message-ID: <413128.c4640208051@nixpkgs.nixlore.dev>
In-Reply-To: <413128@nixpkgs.nixlore.dev>
References: <413128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/413128#issuecomment-4640208051
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's not, I have just tested on NixOS 26.05 and nothing has changed.
My workaround is still necessary:
```nix
  # Workaround of NixOS/nixpkgs#413128
  systemd.services.reload-systemd-vconsole-setup.serviceConfig.ExecStart =
    lib.mkForce (pkgs.writeShellScript "reset-console" ''
      until test -c /dev/dri/card1; do sleep 1; done
      ${pkgs.systemd}/lib/systemd/systemd-vconsole-setup
    '');

```
