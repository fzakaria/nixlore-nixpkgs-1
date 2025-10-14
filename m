From: "alexandre-abrioux" <alexandre-abrioux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: docker: Missing forward rules for custom bridge network
Date: Tue, 14 Oct 2025 20:21:41 +0000
Message-ID: <417641.c3403484920@nixpkgs.nixlore.dev>
In-Reply-To: <417641@nixpkgs.nixlore.dev>
References: <417641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/417641#issuecomment-3403484920
X-GitHub-Login: alexandre-abrioux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had the same issue with Docker containers not being able to access host services. My setup is based on NixOS 25.05. The solution from @anoadragon453 did not work in my case, resulting in the following error during `nixos-rebuild`:
> firewall-reload[135540]: iptables: Bad rule (does a matching rule exist in that chain...

But thanks to him, I found another solution. What works for me is:
```nix
networking.firewall.trustedInterfaces = [ "br+" ];
```
See https://search.nixos.org/options?channel=25.05&query=trustedInterfaces

Thanks to the precious help in this thread :pray:
