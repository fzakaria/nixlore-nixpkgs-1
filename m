From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dhcpcd: 10.0.6 -> 10.1.0
Date: Sun, 28 Jan 2024 21:35:41 +0000
Message-ID: <284123.c1913729151@nixpkgs.nixlore.dev>
In-Reply-To: <284123@nixpkgs.nixlore.dev>
References: <284123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284123#issuecomment-1913729151
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > N-M libraries
> 
> Sorry, I garbled the overlong name 0f NetworkManager.
> 
> > not sure what those are. but for as long as anything uses store path its unavoidable.
> > and using store paths is the whole point of nix, so that this precise version of NetworkManager was built/tested with that precise version of dhcpcd
> 
>     1. Imagine that NetworkManager no longer has to hard-code the `dhcpcd` dependency at configure time -- instead taking it via environment variable.
> 
>     2. Then we can use `makeWrapper`, as I mentioned before, to separate the `dhcpcd`-blissful base package (that others can depend on), from the system service that uses the wrapped binary with environment pointing to `dhcpcd`.

- that would work if you expect users to install dhcpcd, not sure where would you put such information
- by not specifying dhcpcd as a dependency we  would miss ability to test networkmanager when dhcpd updated ( eg this PR ) 

maybe in the future https://nixos.wiki/wiki/Ca-derivations can fix this
