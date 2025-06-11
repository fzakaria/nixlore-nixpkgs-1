From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos-rebuild-ng: enable by default
Date: Wed, 11 Jun 2025 20:53:01 +0000
Message-ID: <415640.c2964161395@nixpkgs.nixlore.dev>
In-Reply-To: <415640@nixpkgs.nixlore.dev>
References: <415640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415640#issuecomment-2964161395
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I agree the `enableNg` option should be temporary, but I don't see why a permanent `package` option couldn't be introduced, with the `default` defined as something like `if cfg.enableNg then ... else ...` until `enableNg` is removed.

I think the easiest way to get this done is to open a PR and get someone to review and merge (not me, I am not really that familiar with this part of the module system except for the parts that involve the `nixos-rebuild-ng` directly).

Edit: probably the best way to do it would be in this function:
https://github.com/NixOS/nixpkgs/blob/7fec418613bdbd70c6e3b9f9b6b3dab8cedefa6a/nixos/modules/installer/tools/tools.nix#L292-L307

This way every one of our tools would have a `package` option.
