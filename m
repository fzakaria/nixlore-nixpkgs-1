From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/console: console font overriden by later boot process
Date: Fri, 01 Aug 2025 22:08:07 +0000
Message-ID: <413128.c3145893925@nixpkgs.nixlore.dev>
In-Reply-To: <413128@nixpkgs.nixlore.dev>
References: <413128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/413128#issuecomment-3145893925
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A simple workaround:
```nix
  systemd.services.reload-systemd-vconsole-setup.serviceConfig.ExecStart =
    lib.mkForce (pkgs.writeShellScript "reset-console" ''
      until test -c /dev/dri/card1; do sleep 1; done
      ${pkgs.systemd}/lib/systemd/systemd-vconsole-setup
    '');

```
