From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wolfssl: ASM/AES-NI/SP Math support; easier variant override
Date: Sat, 21 Oct 2023 21:00:32 +0000
Message-ID: <262594.rc1367797462@nixpkgs.nixlore.dev>
In-Reply-To: <262594.rc1367785196@nixpkgs.nixlore.dev>
References: <262594@nixpkgs.nixlore.dev> <262594.rc1367785196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262594#discussion_r1367797462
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

Are you aware of the `finalAttrs`/`finalPackage` mechanism? It can be used for some quite powerful patterns that don't involve an intermediary `build*` function (because `.override` and `.overrideAttrs` are made to do the right thing for most cases)
