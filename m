From: "emberdart" <emberdart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fail2ban no longer starting after python 3.12 upgrade (unstable)
Date: Tue, 09 Jul 2024 10:54:41 +0000
Message-ID: <325803.c2217322289@nixpkgs.nixlore.dev>
In-Reply-To: <325803@nixpkgs.nixlore.dev>
References: <325803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/325803#issuecomment-2217322289
X-GitHub-Login: emberdart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just did it the old way but yeah:

```nix
let pkgsPan = import (builtins.fetchTarball 
    "https://github.com/pan93412/nixpkgs/archive/refs/heads/fail2ban-update.tar.gz"
  ) {};
in {
-----snip-----
services. fail2ban.package = pkgsPan.fail2ban;
-----blah-----
```
