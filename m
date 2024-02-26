From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sway: 1.8.1 -> 1.9.0
Date: Mon, 26 Feb 2024 02:19:45 +0000
Message-ID: <287805.r1899858324@nixpkgs.nixlore.dev>
In-Reply-To: <287805@nixpkgs.nixlore.dev>
References: <287805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287805#pullrequestreview-1899858324
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The change looks mostly good, but I believe we should also accordingly update [the module](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/programs/wayland/sway.nix#L121-L125) to use `wmenu` instead of `dmenu`

@trofi regarding the build failure, it's because swayfx is a fork based off the older sway, and hence only support wlr 0.16.x. Swayfx upstream needs to bump.
