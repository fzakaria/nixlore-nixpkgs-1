From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] network: make network setup service do not depend on udev, and fix typo with greTunnels
Date: Tue, 18 Feb 2025 14:49:45 +0000
Message-ID: <373931.c2665938085@nixpkgs.nixlore.dev>
In-Reply-To: <373931@nixpkgs.nixlore.dev>
References: <373931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373931#issuecomment-2665938085
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, I run all tests using the scripted networking backend and everything seems ok.
I tried to reproduce your issue in a VM but I couldn't. Specifically I simulated the update by switching back and forth between the current system and this specialisation:
```nix
  specialisation.fake-update.configuration = {
    systemd.services.systemd-udevd                 .serviceConfig.RootDirectory = "/";
    systemd.services.network-addresses-eth1        .serviceConfig.RootDirectory = "/";
    systemd.services.firewall                      .serviceConfig.RootDirectory = "/";
    systemd.services.reload-systemd-vconsole-setup .serviceConfig.RootDirectory = "/";
    systemd.services.dhcpcd                        .serviceConfig.RootDirectory = "/";
    systemd.services.systemd-journald              .serviceConfig.RootDirectory = "/";
    systemd.services.nix-daemon                    .serviceConfig.RootDirectory = "/";
  };
```
but the services are always reloaded without a timeout.

The changes make sense anyway.
