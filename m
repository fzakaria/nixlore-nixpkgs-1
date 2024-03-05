From: "pallix" <pallix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: networking.networkmanager.ensureProfiles.profiles.<name>.ipv4.ignore-auto-dns option does not work
Date: Tue, 05 Mar 2024 09:17:13 +0000
Message-ID: <291868.c1978291895@nixpkgs.nixlore.dev>
In-Reply-To: <291868@nixpkgs.nixlore.dev>
References: <291868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/291868#issuecomment-1978291895
X-GitHub-Login: pallix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok it seems the right setting is `networking.dhcpcd.enable = false;`. It works on my work network, I will try at home also.

I'm not sure why `dhcpd` is activated by default in Nix since the default configuration encourages to use NetworkManager anyway and it works without `dhcpd`?!

Do you think this is something that could be documented? We could add "Note that a domain can still ends up in /etc/resolv.conf when using resolvconf and other dhcp client such as the dhcpd which is enabled by default." to the setting.
