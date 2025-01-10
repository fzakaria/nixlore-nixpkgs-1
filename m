From: "positiveEV" <positiveEV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ovn: fix missing ovsdb binaries
Date: Fri, 10 Jan 2025 10:21:16 +0000
Message-ID: <372478.c2582298856@nixpkgs.nixlore.dev>
In-Reply-To: <372478@nixpkgs.nixlore.dev>
References: <372478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372478#issuecomment-2582298856
X-GitHub-Login: positiveEV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the same feeling, but the ovsdb-server is mandatory to run the OVN northbound and southbound databases, and we might want to run them on a different host than the ovn-controller, which actually requires Open vSwitch (ovs-vswitchd). That's why I believe it should be included in the OVN package.

Another solution would be to create an Open vSwitch package that includes only ovsdb-client, ovsdb-server, and ovsdb-tool, and then add this package as a dependency of the OVN package, similar to how Debian handles openvswitch-common. However, I don't think this approach aligns with the Nix philosophy and may complicate maintenance.

There is also the workaround that I am currently using which is to add `pkgs.openvswitch` to the `systemd.services.<name>.path` option of the ovn-nb-ovsdb service.
