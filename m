From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unreproducible Package: gpsd (socket path)
Date: Fri, 28 Mar 2025 14:00:28 +0000
Message-ID: <393480.c2761451041@nixpkgs.nixlore.dev>
In-Reply-To: <393480@nixpkgs.nixlore.dev>
References: <393480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/393480#issuecomment-2761451041
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > That's an interesting data point. Do you know on what nixpkgs version (commit) you are?
>
> I wasn't sure how to check this so I googled and found this `nix-instantiate --eval -E '(import <nixpkgs> {}).lib.version'`. This is the output I get: `"25.05pre773343.1750f3c1c894"`

Right - that means you're on nixpkgs 1750f3c1c894

> Please I'm new to nix, forgive me if I'm doing something wrong here.

No problem at all!

So, I just tried on 1750f3c1c894, and I'm still getting a difference. This means there's something that is similar on your machine and on Hydra (our CI system), that is different on my machine. Perhaps you could have a quick look what part of the build generates `/run/%s%s.sock` or `/var/run/%s%s.sock`, that might give us a hint?
