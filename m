From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] etcd_3_5: fix update script
Date: Wed, 30 Apr 2025 14:18:17 +0000
Message-ID: <403032.c2842144392@nixpkgs.nixlore.dev>
In-Reply-To: <403032@nixpkgs.nixlore.dev>
References: <403032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403032#issuecomment-2842144392
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Or is it to use nix-prefetch-url over nurl?

Yes, that one. The [docs](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/go.section.md#vendorhash-var-go-vendorhash) explicitly state to use `nix-prefetch -E "{ sha256 }: ((import ./. { }).my-package.overrideAttrs { vendorHash = sha256; }).goModules"` for retrieving the vendor hash, so in theory `nurl` shouldn't be used for go packages to do this.
