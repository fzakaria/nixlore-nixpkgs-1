From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgs/README: Adjust version digit requirement from must to should
Date: Sun, 14 Jul 2024 23:29:22 +0000
Message-ID: <327160.c2227518010@nixpkgs.nixlore.dev>
In-Reply-To: <327160@nixpkgs.nixlore.dev>
References: <327160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327160#issuecomment-2227518010
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This will break update scripts, bots, and tooling that separates out version

This phrasing suggests (even if it does not imply) that some update scripts, bots, and tooling will cease to function because of this change. This is not the case: at most, bots and tooling might not work correctly for those particular packages. They can't possibly cease to function, because there are already packages that don't follow #234201. Examples include (from a quick search of `"unstable`):

- https://github.com/NixOS/nixpkgs/blob/ca5fd99379e0050c861abd7156123105fe77d6f5/pkgs/misc/uq/default.nix#L8
- https://github.com/NixOS/nixpkgs/blob/ca5fd99379e0050c861abd7156123105fe77d6f5/pkgs/by-name/co/cosmic-panel/package.nix#L15
- https://github.com/NixOS/nixpkgs/blob/ca5fd99379e0050c861abd7156123105fe77d6f5/pkgs/by-name/ct/ctx/package.nix#L18
- https://github.com/NixOS/nixpkgs/blob/ca5fd99379e0050c861abd7156123105fe77d6f5/pkgs/os-specific/linux/mmc-utils/default.nix#L5

Separately: I'd like to know what bots and tooling you'd expect to behave incorrectly, so that if there's something I am unaware of, I can be aware of it in the future.
