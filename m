From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wolfssl: ASM/AES-NI/SP Math support; easier variant override
Date: Sat, 21 Oct 2023 19:18:41 +0000
Message-ID: <262594.rc1367785196@nixpkgs.nixlore.dev>
In-Reply-To: <262594.patch.3d808c4aa3e7@nixpkgs.nixlore.dev>
References: <262594@nixpkgs.nixlore.dev> <262594.patch.3d808c4aa3e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262594#discussion_r1367785196
X-GitHub-Login: risicle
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

Do you _actually_ want to do it this way? Adding a third level of overridability?

Which is the bit of this that's not doable using a combination of the existing `callPackage`-level `.override` and `.overrideAttrs`?
