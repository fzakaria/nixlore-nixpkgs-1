From: "Slabity" <Slabity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dnsmasq : warning: interface enp193s0f3u1 does not currently exist but the interface is shown in ip a output
Date: Tue, 10 Sep 2024 01:50:25 +0000
Message-ID: <340870.c2339451632@nixpkgs.nixlore.dev>
In-Reply-To: <340870@nixpkgs.nixlore.dev>
References: <340870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/340870#issuecomment-2339451632
X-GitHub-Login: Slabity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`dnsmasq` will wait for `network.target` to be reached before it's started, but that only ensures at least 1 interface is up, not specifically the interface you are looking for.

The warning is benign though, and `dnsmasq` will simply attach itself to that interface once it's actually available. This is probably the behavior you want if you're just trying to set it up as a basic DHCP server.

If you do need `dnsmasq` to wait until that interface is up though, you can either add a `requires` for the service file to wait for that interface. Something like `systemd.services.dnsmasq.requires = [ "sys-subsystem-net-devices-enp193s0f3u1.device" ];` (you might need to modify this a bit).
