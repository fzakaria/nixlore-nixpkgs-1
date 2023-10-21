From: "vifino" <vifino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wolfssl: ASM/AES-NI/SP Math support; easier variant override
Date: Sat, 21 Oct 2023 19:42:30 +0000
Message-ID: <262594.rc1367788858@nixpkgs.nixlore.dev>
In-Reply-To: <262594.rc1367785196@nixpkgs.nixlore.dev>
References: <262594@nixpkgs.nixlore.dev> <262594.rc1367785196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262594#discussion_r1367788858
X-GitHub-Login: vifino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/wolfssl/default.nix b/pkgs/development/libraries/wolfssl/default.nix
> @@ -6,73 +6,102 @@
> [...]
> -    patchShebangs ./scripts
> -    # ocsp tests require network access
> -    sed -i -e '/ocsp\.test/d' -e '/ocsp-stapling\.test/d' scripts/include.am
> -    # ensure test detects musl-based systems too
> -    substituteInPlace scripts/ocsp-stapling2.test \
> -      --replace '"linux-gnu"' '"linux-"'
> -  '';
> +  buildWolfSSL = lib.makeOverridable

I'm indecisive, really.

My thought was to make it as ergonomic as possible to override the derivations, as the variants will grow a lot when more support is added to specific builds and one might want to override the feature flags quickly to add specific optimizations and such.

But I think the `overrideAttrs` could suffice now that `buildWolfSSL` exists in general and one isn't forced to respecify all flags.
Adding flags will be a bit more verbose, but if you prefer to not add this extra layer, I'll remove that bit.
