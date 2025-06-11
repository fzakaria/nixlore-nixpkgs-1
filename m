From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos-rebuild-ng: enable by default
Date: Wed, 11 Jun 2025 20:50:03 +0000
Message-ID: <415640.c2964142386@nixpkgs.nixlore.dev>
In-Reply-To: <415640@nixpkgs.nixlore.dev>
References: <415640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415640#issuecomment-2964142386
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The `system.rebuild` module is supposed to be temporary

I think it makes sense to have a `package` option _somewhere_ for a package installed by the module system. Is there precedent for other installed-by-default packages having a `package` option?

I agree the `enableNg` option should be temporary, but I don't see why a permanent `package` option couldn't be introduced, with the `default` defined as something like `if cfg.enableNg then ... else ...` until `enableNg` is removed.
