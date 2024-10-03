From: "Zocker1999NET" <Zocker1999NET@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/bind: Fix cacheNetworks option
Date: Thu, 03 Oct 2024 00:19:23 +0000
Message-ID: <335832.c2390227902@nixpkgs.nixlore.dev>
In-Reply-To: <335832@nixpkgs.nixlore.dev>
References: <335832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335832#issuecomment-2390227902
X-GitHub-Login: Zocker1999NET
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree with you that `allow-query-cache` is the better option considering the description of `cacheNetworks`. Through, it might be that some users are relying on `allow-query` to be defined by `cacheNetworks`, so I would add a release note nonetheless.

Also, I catched that the `services.bind.zones.<name>.allowQuery` option’s description explains that `allow-query` is set by `cacheNetworks`, so I think this description should be adapted as well (IMO that additional note probably can be removed).

> * [ ]  There's `nixos/test/bind.nix` and I don't know how to run it.

Just in case you haven’t figured it out yet: with your branch checked out, from the nixpkgs root, run: `nix-build -A nixosTests.bind` or `nix build .#nixosTests.bind` (with flakes enabled).

On the current commit 8f16ef25cb2ee37cb1018e6cddaab82d93868858 I ran following tests, which were all successful:
- `.acme`
  - over two imports, this does import the file https://github.com/NixOS/nixpkgs/blob/8f16ef25cb2ee37cb1018e6cddaab82d93868858/nixos/tests/common/resolver.nix which uses the `cacheNetworks` setting
- `.bind`
  - but that does not use the `cacheNetworks` setting
