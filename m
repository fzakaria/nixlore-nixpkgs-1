From: "antifuchs" <antifuchs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Don't stop systemd-{networkd,resolved,udevd} on config switch
Date: Wed, 08 Jan 2025 18:47:54 +0000
Message-ID: <372196.c2578380948@nixpkgs.nixlore.dev>
In-Reply-To: <372196@nixpkgs.nixlore.dev>
References: <372196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372196#issuecomment-2578380948
X-GitHub-Login: antifuchs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Built a system configuration to test it, and here's the pertinent dry-activate lines:

```
would stop the following units: atuin.service, buildbot-master.service, [...], systemd-tmpfiles-resetup.service
would NOT stop the following changed units: libvirt-guests.service, libvirtd.service, virtlogd.service
would activate the configuration...
would reload the following units: buildbot-worker.service, dbus.service
would restart the following units: nix-daemon.service, polkit.service, systemd-networkd.service, systemd-resolved.service, systemd-udevd.service
would start the following units: atuin.service, buildbot-master.service, [...], systemd-tmpfiles-resetup.service
```

Notice the restart of networkd and resolved! Think we are on the winning path (:
