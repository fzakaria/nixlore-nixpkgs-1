From: "liketechnik" <liketechnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vpn-slice: add iproute2,iptables to propagatedBuildInputs
Date: Mon, 16 Oct 2023 14:52:51 +0000
Message-ID: <261216.c1764659058@nixpkgs.nixlore.dev>
In-Reply-To: <261216@nixpkgs.nixlore.dev>
References: <261216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261216#issuecomment-1764659058
X-GitHub-Login: liketechnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Whoops, like this it breaks the darwin builds of the package, since iproute2 isn't available there:
```
       error: Package ‘iproute2-6.4.0’ in /private/var/lib/ofborg/checkout/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/macstadium-x86-44911507/pkgs/os-specific/linux/iproute/default.nix:75 is not available on the requested hostPlatform:
         hostPlatform.config = "x86_64-apple-darwin"
```
(https://logs.ofborg.org/?key=nixos/nixpkgs.261216&attempt_id=46c65091-33df-4778-98a5-2f831fc4a33a)

According to the vpn-slice README, it uses the `route` command on macos:

> Supported OSes:
>  - Linux kernel 3.x+ with [iproute2](https://en.wikipedia.org/wiki/iproute2) and [iptables](https://en.wikipedia.org/wiki/iptables) utilities (used for all routing setup)
>  - macOS 10.x with BSD [route](https://en.wikipedia.org/wiki/Route_(command))

Trying to figure out how to put this into a NixOs package definition now...
