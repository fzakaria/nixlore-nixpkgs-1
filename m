From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/misc/nixpkgs add setting nixpkgs.config.allowUnfreePackages = ["list" "of" "packages"]
Date: Mon, 07 Apr 2025 18:37:12 +0000
Message-ID: <396595.c2784229713@nixpkgs.nixlore.dev>
In-Reply-To: <396595@nixpkgs.nixlore.dev>
References: <396595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396595#issuecomment-2784229713
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would appreciate some guidance on how to reproduce / avoid this.

Looking at [generic/check-meta.nix#126](https://github.com/NixOS/nixpkgs/blob/33873b2392e066bea63a2fcf0c882fc487553868/pkgs/stdenv/generic/check-meta.nix#L126) it looks like the safest way to solve this would be to enhance that code to change the fallback function to look into `nixpkgs.config.allowUnfreePackages` by default, and not have a type for that thing at all, but just some configuration.

The whole thing is constructed in this strange way, which makes me think that there may be a rationale behind this? Perhaps something like that one can share the `nixpkgs.config` variable safely with a new instance of nixpkgs when importing it?

I have to admit that I don't really understand why this is built like this. :/
