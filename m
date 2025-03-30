From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pulumi: 3.156.0 -> 3.162.0
Date: Sun, 30 Mar 2025 17:42:24 +0000
Message-ID: <393740.c2764669873@nixpkgs.nixlore.dev>
In-Reply-To: <393740@nixpkgs.nixlore.dev>
References: <393740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393740#issuecomment-2764669873
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It’s not obvious to me how to apply [experimental-update-script-combinators](https://github.com/NixOS/nixpkgs/blob/master/pkgs/common-updater/combinators.nix) here. I assume a sequence of `nix-update-script` followed by `update-source-version --ignore-same-version` for `pulumiPackages.pulumi-{go,nodejs,python}`?

I have zero experience with them either, so far - but I have a feeling that they are made for stuff like this, so I'm hoping those could help :)

I looked for another `buildGoModule` case and I found this:

https://github.com/NixOS/nixpkgs/blob/1a6a48584a86527c299cd91f14f09e2af430ab1a/pkgs/by-name/mo/mozillavpn/package.nix#L109-L115

This seems very similar, except that it's in the same file. But I think this should work here, too, right?
