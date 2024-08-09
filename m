From: "TheDelus" <TheDelus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `hostnamectl hostname --static` should be allowed
Date: Fri, 09 Aug 2024 14:11:20 +0000
Message-ID: <285464.c2278040827@nixpkgs.nixlore.dev>
In-Reply-To: <285464@nixpkgs.nixlore.dev>
References: <285464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/285464#issuecomment-2278040827
X-GitHub-Login: TheDelus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since I came here while searching for a way to dynamically change the `hostname` to the `machine-id` on boot I want to leave my (hacky) solution here:

```nix
  # /etc/hostname symlink is not created on empty hostName in config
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
      ${pkgs.coreutils}/bin/echo "system-''$(cat /etc/machine-id)" > /etc/hostname
    '';

    # Ensure the service runs on boot
    wantedBy = [ "multi-user.target" ];
  };

```

It seems to be working fine. But I am not sure if this will break anything.
