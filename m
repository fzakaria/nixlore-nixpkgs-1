From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nixos-containers: inherit {base,extra}Modules
Date: Thu, 17 Oct 2024 14:09:12 +0000
Message-ID: <349163.c2419660304@nixpkgs.nixlore.dev>
In-Reply-To: <349163@nixpkgs.nixlore.dev>
References: <349163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349163#issuecomment-2419660304
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm pretty sure it's supposed to be a completely independent NixOS, also considering a completely different version can be loaded with the `nixpkgs` option.
That's just what users expect from a container, to be unaffected by host configuration.

I imagine this would be useful for testing "what if I'd already upstreamed my module", so perhaps it could be an explicit opt-in? Something like `containers.<name>.inheritNixOS = true;`? And then have an assertion that `nixpkgs` is unset.
