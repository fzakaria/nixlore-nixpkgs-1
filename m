From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] freebsd: various improvements and new packages
Date: Wed, 12 Jun 2024 09:32:45 +0000
Message-ID: <315176.c2162551660@nixpkgs.nixlore.dev>
In-Reply-To: <315176@nixpkgs.nixlore.dev>
References: <315176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315176#issuecomment-2162551660
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> separateDebugInfo?

it is already separate. i just added `outputs = [ "out" "dev" "debug" ];` to the freebsd.libcxxrt and everything worked. 

```
$ nix-store --query --tree $(nix-build -A pkgsCross.x86_64-freebsd.freebsd.libcxxrt)
/nix/store/ayhjr7cgvp5hx3b34dxm16rc21v8pp0q-libcxxrt-x86_64-unknown-freebsd-14.0.0
└───/nix/store/9lzbpwsl4wqg7x10mdni6gy120smlmmy-libc-x86_64-unknown-freebsd-14.0.0
    └───/nix/store/9lzbpwsl4wqg7x10mdni6gy120smlmmy-libc-x86_64-unknown-freebsd-14.0.0 [...]
```
