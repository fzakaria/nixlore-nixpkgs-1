From: "marcusramberg" <marcusramberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.NetSNMP: use libredirect.hook
Date: Fri, 28 Feb 2025 21:00:44 +0000
Message-ID: <385614.rc1976005033@nixpkgs.nixlore.dev>
In-Reply-To: <385614.patch.6d7ccd9566c5@nixpkgs.nixlore.dev>
References: <385614@nixpkgs.nixlore.dev> <385614.patch.6d7ccd9566c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385614#discussion_r1976005033
X-GitHub-Login: marcusramberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -19310,10 +19310,10 @@ with self; {
> [...]
>      preCheck =
> -      (lib.optionalString stdenv.hostPlatform.isLinux ''
> +      lib.optionalString stdenv.hostPlatform.isLinux ''
>          export NIX_REDIRECTS=/etc/protocols=${pkgs.iana-etc}/etc/protocols
> -        export LD_PRELOAD=${pkgs.libredirect}/lib/libredirect.so
> -      '');
> +      '';
> +    nativeCheckInputs = lib.optioanls stdenv.hostPlatform.isLinux [ pkgs.libredirect.hook ];

```suggestion
    nativeCheckInputs = lib.optionals stdenv.hostPlatform.isLinux [ pkgs.libredirect.hook ];
```
?
