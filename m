From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] darwin: change the SDK pattern, update the SDKs, and update source releases
Date: Thu, 03 Oct 2024 20:40:53 +0000
Message-ID: <346043.rc1786821187@nixpkgs.nixlore.dev>
In-Reply-To: <346043.rc1786089020@nixpkgs.nixlore.dev>
References: <346043@nixpkgs.nixlore.dev> <346043.rc1786089020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346043#discussion_r1786821187
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-source-releases/mkAppleDerivation.nix b/pkgs/os-specific/darwin/apple-source-releases/mkAppleDerivation.nix
> @@ -0,0 +1,90 @@
> [...]
> +let
> +  hasBasenamePrefix = prefix: file: lib.hasPrefix prefix (baseNameOf file);
> +in
> +lib.makeOverridable (
> +  attrs:
> +  let
> +    attrs' = if lib.isFunction attrs then attrs else _: attrs;
> +    attrsFixed = lib.fix attrs';

This is based on loosely on FreeBSD’s [mkDerivation][1]. The approach it takes to supporting different stdenvs is to use an attribute on the derivation. I try to support that here, but I also want to support the fixed point form of `mkDerivation`, so I have to `lib.fix` the derivation function to get those attributes.

[1]: https://github.com/NixOS/nixpkgs/blob/fad2f765591104fea7664adb79f3f57d2e6a269a/pkgs/os-specific/bsd/freebsd/pkgs/mkDerivation.nix
