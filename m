From: "sdht0" <sdht0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] kdePackages: Frameworks 6.14 -> 6.15, Plasma 6.3.5 -> 6.4
Date: Wed, 11 Jun 2025 15:56:51 +0000
Message-ID: <407400.c2963367645@nixpkgs.nixlore.dev>
In-Reply-To: <407400@nixpkgs.nixlore.dev>
References: <407400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407400#issuecomment-2963367645
X-GitHub-Login: sdht0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @SuperSandro2000!

Are there any technical reasons why these paths can't be combined into a single logical directly in say `/run/current-system`?

In general, I think using these individual paths is okay (and necessary) when building packages, but when running nixos or even nix-shell, we should create a FHS-like layout that can then be used with just a single entry. Basically `/run/current-system/sw/bin` but for all the other directories. I'm just not sure if this will have implications for package mismatch, esp. with multiple versions.
