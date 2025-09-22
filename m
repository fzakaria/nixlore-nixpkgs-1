From: "traverseda" <traverseda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `hostnamectl hostname --static` should be allowed
Date: Mon, 22 Sep 2025 17:07:03 +0000
Message-ID: <285464.c3320234410@nixpkgs.nixlore.dev>
In-Reply-To: <285464@nixpkgs.nixlore.dev>
References: <285464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/285464#issuecomment-3320234410
X-GitHub-Login: traverseda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, sorry for the ping just learning about transient hostnames now. I've modified your hack to set transient hostname as well.

```nix

  networking.hostName = lib.mkForce "";
  systemd.services.set-machine-id-as-hostname = {
    description = "Set hostname from /etc/machine-id";

    # Run after the system has booted and the filesystem is mounted
    after = [ "network.target" ];

    # Set to run before the hostname is set
    before = [ "systemd-hostnamed.service" ];

    serviceConfig = {
      User = "root";
      Group = "root";
      Type = "oneshot";
      RemainAfterExit = true;
    };

    script = ''
      HOSTNAME="system-$(cat /etc/machine-id)"
      ${pkgs.coreutils}/bin/echo "$HOSTNAME" > /etc/hostname
      ${pkgs.util-linux}/bin/hostname "$HOSTNAME"
    '';

    # Ensure the service runs on boot
    wantedBy = [ "multi-user.target" ];
  };
```
