From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haproxy: 2.9.2 -> 2.9.3; Enable QUIC support
Date: Sun, 22 Oct 2023 16:39:53 +0000
Message-ID: <262401.rc1367934512@nixpkgs.nixlore.dev>
In-Reply-To: <262401.r1691460942@nixpkgs.nixlore.dev>
References: <262401@nixpkgs.nixlore.dev> <262401.r1691460942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262401#discussion_r1367934512
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/wolfssl/default.nix b/pkgs/development/libraries/wolfssl/default.nix
> @@ -6,73 +6,102 @@
> [...]
> +        # ocsp tests require network access
> +        sed -i -e '/ocsp\.test/d' -e '/ocsp-stapling\.test/d' scripts/include.am
> +        # ensure test detects musl-based systems too
> +        substituteInPlace scripts/ocsp-stapling2.test \
> +          --replace '"linux-gnu"' '"linux-"'
> +      '';
> +
> +      configureFlags = (map (o: "--enable-${o}") ([

I would rather remove this map to make things easier and simpler when consulting the upstream doc
