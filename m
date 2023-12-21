From: "htngr" <htngr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nftables firewall blocks requests to dnsmasq DHCP
Date: Thu, 21 Dec 2023 11:21:12 +0000
Message-ID: <263359.c1866082883@nixpkgs.nixlore.dev>
In-Reply-To: <263359@nixpkgs.nixlore.dev>
References: <263359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/263359#issuecomment-1866082883
X-GitHub-Login: htngr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @khaled Instead of `networking.firewall.trustedInterfaces = [ "lxdbr0" "virbr0" ];` I've recently found that it also works with allowing only the dnsmasq ports 53 and 67, similar to how @duament suggested.
> 
> ```
>   networking.firewall.interfaces.lxdbr0.allowedTCPPorts = [ 53 ];
>   networking.firewall.interfaces.virbr0.allowedTCPPorts = [ 53 ];
>   networking.firewall.interfaces.lxdbr0.allowedUDPPorts = [ 53 67 ];
>   networking.firewall.interfaces.virbr0.allowedUDPPorts = [ 53 67 ];
> ```
This solved #255110 for me.
