From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] s7: init at 11.2-unstable-2024-11-02
Date: Sun, 03 Nov 2024 14:50:14 +0000
Message-ID: <326772.rc1826999004@nixpkgs.nixlore.dev>
In-Reply-To: <326772.patch.6fb9a340d79c@nixpkgs.nixlore.dev>
References: <326772@nixpkgs.nixlore.dev> <326772.patch.6fb9a340d79c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326772#discussion_r1826999004
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/s7/s7/package.nix b/pkgs/by-name/s7/s7/package.nix
> @@ -0,0 +1,159 @@
> [...]
> +  patchPhase = ''
> +    runHook prePatch
> +
> +    substituteInPlace s7.c \
> +        --replace-fail libc_s7.so $out/lib/libc_s7.so
> +
> +    runHook postPatch
> +  '';

Please use `prePatch` or `postPatch` instead.  Specifying a custom `patchPhase` almost always ignores patches specified by `patches = [ ... ];`.

https://github.com/NixOS/nixpkgs/blob/70cfc062e07f7da2256fb8d04905a45041387366/pkgs/stdenv/generic/setup.sh#L1327-L1352
