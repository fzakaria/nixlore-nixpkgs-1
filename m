From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Emergency mode needs to provide network access
Date: Tue, 20 Jan 2026 21:09:56 +0000
Message-ID: <295773.c3774964915@nixpkgs.nixlore.dev>
In-Reply-To: <295773@nixpkgs.nixlore.dev>
References: <295773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295773#issuecomment-3774964915
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also had the issue that an SSD in my system died and NixOS was not booting anymore (https://github.com/NixOS/nixpkgs/issues/32588).

I got networking working in the emergency mode, but a rebuild switch was still not working (https://github.com/NixOS/nixpkgs/issues/482080).
```
ip link set <Interface> up
up addr add <IP>/<Subnet> dev <Interface>
ip route add default via <Gateway IP>
echo "nameserver 9.9.9.9" >/etc/resolv.conf
```
Then ping works with domains.

DHCP would be nice, but `dhclient` does not exist.
