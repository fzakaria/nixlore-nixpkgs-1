From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] krb5: merge krb5 and libkrb5 with krb5.lib output
Date: Wed, 10 Jul 2024 19:18:35 +0000
Message-ID: <325926.rc1672820813@nixpkgs.nixlore.dev>
In-Reply-To: <325926.patch.311277204d03@nixpkgs.nixlore.dev>
References: <325926@nixpkgs.nixlore.dev> <325926.patch.311277204d03@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325926#discussion_r1672820813
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1145,19 +1145,21 @@ with pkgs;
> [...]
> +        krb5 = (buildPackages.krb5.override {
>            fetchurl = stdenv.fetchurlBoot;
>            inherit pkg-config perl openssl;
> +          withLibedit = false;
> +          byacc = buildPackages.byacc.override { fetchurl = stdenv.fetchurlBoot; };
>            keyutils = buildPackages.keyutils.override { fetchurl = stdenv.fetchurlBoot; };
> -        };
> +        }).lib;

Probably needs `dev` too?
