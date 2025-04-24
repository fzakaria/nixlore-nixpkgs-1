From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libblake3: fix FreeBSD cross-compile builds
Date: Thu, 24 Apr 2025 09:40:41 +0000
Message-ID: <401250.rc2057983631@nixpkgs.nixlore.dev>
In-Reply-To: <401250.rc2057384585@nixpkgs.nixlore.dev>
References: <401250@nixpkgs.nixlore.dev> <401250.rc2057384585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401250#discussion_r2057983631
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libblake3/package.nix b/pkgs/by-name/li/libblake3/package.nix
> @@ -28,6 +29,20 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +      hash = "sha256-9qABZTDI3D+m6Tn3I2Zz4qEWEC6pcCZEOpSvLCnbt04=";
> +    })
> +  ];
> +
> +  patchPhase = ''
> +    pushd ..
> +    patchPhase
> +    popd

Yes :)

However, `patch` has builtin support for this, so I suggest replacing it with `patchFlags = [ "-d" ".." ];` so we don't have to mess with phases
