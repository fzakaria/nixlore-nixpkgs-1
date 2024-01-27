From: "deepfire" <deepfire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dhcpcd: 10.0.6 -> 10.1.0
Date: Sat, 27 Jan 2024 18:31:17 +0000
Message-ID: <284123.c1913285555@nixpkgs.nixlore.dev>
In-Reply-To: <284123@nixpkgs.nixlore.dev>
References: <284123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284123#issuecomment-1913285555
X-GitHub-Login: deepfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Trick question -- why a dhcpcd bump causes 2500+ rebuilds?
> 
> silly answer would be because it has a lot of direct and indirect reverse dependencies, are you after any specific dependency ?
> 
> EDIT: networkmanager depends on dhcpcd, which means pretty much all desktop environments need to be rebuilt

I guess that's the essence of my actual question -- I've seen that the full path to `dhcpcd` is essentially hard-coded into the build process -- and I wonder if that's indeed prudent and unavoidable -- say by using environement variables in NetworkManager and using `makeWrapper` to split the N-M libraries (now devoid of direct dependency) from the wrapped runtime (that'll remain dependent on `dhcpcd` directly)..
