From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imhex-bin: init at 1.35.4
Date: Mon, 29 Jul 2024 05:02:38 +0000
Message-ID: <330284.c2254950372@nixpkgs.nixlore.dev>
In-Reply-To: <330284@nixpkgs.nixlore.dev>
References: <330284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330284#issuecomment-2254950372
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm on a mobile device and cannot easily access your previous so I'm going to answer from memory, which may not be entirely accurate.

The imhex package defined an llvm input, which was overwritten in all-packages nix with llvmPackages_17. In the package I proposed in  previous comment I used llvmPackages_17 directly as an input. That did the trick.

It's seems to be a trade-off where I haven't seen clear guidance from nixpkgs yet.
Either standalone packages below pkgs/by-name or flexibility in overwriting input/dependencies from a single place that is all-packages.nix.
Note that there are packages residing under pkgs/by-name that have their inputs overwritten.

Hopefully I've been able to explain well the approach I've taken, if not, please ask me to clarify and I'll gladly answer in greater detail 🙂
