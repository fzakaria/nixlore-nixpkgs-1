From: "deepfire" <deepfire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dhcpcd: 10.0.6 -> 10.1.0
Date: Sun, 28 Jan 2024 13:42:59 +0000
Message-ID: <284123.c1913601181@nixpkgs.nixlore.dev>
In-Reply-To: <284123@nixpkgs.nixlore.dev>
References: <284123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284123#issuecomment-1913601181
X-GitHub-Login: deepfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > N-M libraries

Sorry, I garbled the overlong name 0f NetworkManager.
 
> not sure what those are. but for as long as anything uses store path its unavoidable.
>
> and using store paths is the whole point of nix, so that this precise version of NetworkManager was built/tested with that precise version of dhcpcd

1. Imagine that NetworkManager no longer has to hard-code the `dhcpcd` dependency at configure time -- instead taking it via environment variable.  
2. Then we can use `makeWrapper`, as I mentioned before, to separate the `dhcpcd`-blissful base package (that others can depend on), from the system service that uses the wrapped binary with environment pointing to `dhcpcd`.
