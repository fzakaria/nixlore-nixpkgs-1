From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wslay: fix package
Date: Tue, 26 Mar 2024 02:55:20 +0000
Message-ID: <298958.rc1538522927@nixpkgs.nixlore.dev>
In-Reply-To: <298958.patch.9b795711fa45@nixpkgs.nixlore.dev>
References: <298958@nixpkgs.nixlore.dev> <298958.patch.9b795711fa45@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298958#discussion_r1538522927
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ws/wslay/package.nix b/pkgs/by-name/ws/wslay/package.nix
> @@ -12,15 +22,19 @@ stdenv.mkDerivation rec {
> [...]
> +  configurePhase = ''
> +    ${autoconf}/bin/autoreconf -i
> +    ${automake}/bin/automake
> +    ${autoconf}/bin/autoconf
> +    ./configure --prefix $out
> +  '';
> +
> +  nativeBuildInputs = [ autoconf automake libtool pkg-config sphinx nettle ];

```suggestion
  nativeBuildInputs = [ autoreconfHook pkg-config sphinx nettle ];
```

The standard way to do the whole `configurePhase` here in Nixpkgs is simply to use [autoreconfHook](https://github.com/NixOS/nixpkgs/blob/master/doc/hooks/autoconf.section.md).

Also, I doubt if `nettle` is really used, since `strictDeps` is enabled here and `nettle` has no native binaries. Check if moving that to `buildInputs` makes a difference.
