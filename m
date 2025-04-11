From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/misc/nixpkgs add setting nixpkgs.config.allowUnfreePackages = ["list" "of" "packages"]
Date: Fri, 11 Apr 2025 20:37:46 +0000
Message-ID: <396595.c2797967521@nixpkgs.nixlore.dev>
In-Reply-To: <396595@nixpkgs.nixlore.dev>
References: <396595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396595#issuecomment-2797967521
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@roberth I think I found a better way to integrate this functionality. This involves a custom merge function on the `nixpkgs.config` type (which seems a bit messy), but the beauty is, that building the predicate now happens in `check-meta.nix` as a fallback if no predicate is defined. Therefore hopefully sidestepping the eval failure I this idea created before.

To me,  there should probably be some sort of assertion to prevent you defining both a predicate and the list of package names, but at least it works, and doesn't complain in the nixpkgs checks, so this is hopefully a good start.
