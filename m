From: "coderofsalvation" <coderofsalvation@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redbean: init at 2.2
Date: Tue, 09 Jan 2024 10:07:31 +0000
Message-ID: <278907.rc1445883486@nixpkgs.nixlore.dev>
In-Reply-To: <278907.rc1442909633@nixpkgs.nixlore.dev>
References: <278907@nixpkgs.nixlore.dev> <278907.rc1442909633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278907#discussion_r1445883486
X-GitHub-Login: coderofsalvation
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/redbean/package.nix b/pkgs/by-name/ra/redbean/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +  src = fetchurl {
> +    url = "https://redbean.dev/redbean-${version}.com";
> +    sha256 = "db8fc7cc5a7703b7ccb830a366eb69e728fc7892fd3ecc093c089d837aa5b91b";
> +  };
> +
> +  unpackPhase = "cp $src redbean.com";
> +
> +  nativeBuildInputs = [];

indeed, the nativeBuildInputs can be omitted.
Omitting the unpackPhase however triggers this error, so I'm leaving it in:
```
$ nix-build -E 'with import <nixpkgs> { }; callPackage ./pkgs/by-name/ra/redbean/package.nix { }'
this derivation will be built:
  /nix/store/ryvjak4scd2d6z0hylfx98p2p1vxylnl-redbean-2.2.drv
building '/nix/store/ryvjak4scd2d6z0hylfx98p2p1vxylnl-redbean-2.2.drv'...
unpacking sources
unpacking source archive /nix/store/0dv1j8vkim8l6scn96mxbc1g9hw99q6n-redbean-2.2.com
do not know how to unpack source archive /nix/store/0dv1j8vkim8l6scn96mxbc1g9hw99q6n-redbean-2.2.com
error: builder for '/nix/store/ryvjak4scd2d6z0hylfx98p2p1vxylnl-redbean-2.2.drv' failed with exit code 1;
       last 3 log lines:
       > unpacking sources
       > unpacking source archive /nix/store/0dv1j8vkim8l6scn96mxbc1g9hw99q6n-redbean-2.2.com
       > do not know how to unpack source archive /nix/store/0dv1j8vkim8l6scn96mxbc1g9hw99q6n-redbean-2.2.com
       For full logs, run 'nix log /nix/store/ryvjak4scd2d6z0hylfx98p2p1vxylnl-redbean-2.2.drv'.
```
