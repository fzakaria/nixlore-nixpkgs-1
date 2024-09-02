From: "NobbZ" <NobbZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bleep: init at 0.0.7
Date: Mon, 02 Sep 2024 09:28:00 +0000
Message-ID: <321599.rc1740606116@nixpkgs.nixlore.dev>
In-Reply-To: <321599.rc1740193773@nixpkgs.nixlore.dev>
References: <321599@nixpkgs.nixlore.dev> <321599.rc1740193773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321599#discussion_r1740606116
X-GitHub-Login: NobbZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/bleep/package.nix b/pkgs/by-name/bl/bleep/package.nix
> @@ -0,0 +1,91 @@
> [...]
> +    stdenv.cc.cc
> +  ];
> +
> +  unpackPhase = ''
> +    runHook preUnpack
> +    tar -xf $src
> +    runHook postUnpack
> +  '';

`fetchzip` does unpack as part of its own thing.

`mkDerivation`s default `unpackPhase` does unpack `$src` if it is a tarball or zip (IIRC for ZIP you need to have zip in the `nativeBuildInputs`) or it copies recursively if `$src` is plain folder.
