From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/network-interfaces-systemd: improve default ethernet network matching
Date: Sat, 16 Nov 2024 20:30:59 +0000
Message-ID: <347283.c2480801418@nixpkgs.nixlore.dev>
In-Reply-To: <347283@nixpkgs.nixlore.dev>
References: <347283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347283#issuecomment-2480801418
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yea I've been wondering about changing it to work like this for a while now. They [do this in `systemd-network-generator` for the `ip=dhcp` kernel param](https://github.com/systemd/systemd/blob/248eeec612d50e75c9da541721eeea8ac72e27ea/src/network/generator/network-generator.c#L1320-L1321) for exactly the reasons you described. In fact, they go so far as to use `Type=!loopback`, presumably because that would allow it to work for wlans. So I wonder if we should do the same and eliminate the catchall network we have for wlans a little further down in `nixos/modules/tasks/network-interfaces-systemd.nix`. What do you think? Is that a good idea? Or is it better to just match `ether` and `WLANInterfaceType=station` separately?
