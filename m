From: "yuyuyureka" <yuyuyureka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/misc/nixpkgs add setting nixpkgs.config.allowUnfreePackages = ["list" "of" "packages"]
Date: Tue, 27 Jan 2026 12:03:41 +0000
Message-ID: <396595.c3804827277@nixpkgs.nixlore.dev>
In-Reply-To: <396595@nixpkgs.nixlore.dev>
References: <396595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396595#issuecomment-3804827277
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for your patience in waiting for the review and merge.

There are two followup tasks here:
- Tree-wide, use the new option where it makes sense (https://github.com/NixOS/nixpkgs/pull/484367)
- In pkgs/stdenv/generic/check-meta.nix you will find the code which suggests allowUnfreePredicates to the user to allow specific unfree packages when attempting to eval them. This should be changed to suggest allowUnfreePackages instead, although this requires a slight rework of `remediate_allowlist` / `remediate_predicate`.
