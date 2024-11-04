From: "rc-zb" <rc-zb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] s7: init at 11.2-unstable-2024-11-02
Date: Mon, 04 Nov 2024 02:01:28 +0000
Message-ID: <326772.rc1827125313@nixpkgs.nixlore.dev>
In-Reply-To: <326772.rc1826999004@nixpkgs.nixlore.dev>
References: <326772@nixpkgs.nixlore.dev> <326772.rc1826999004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326772#discussion_r1827125313
X-GitHub-Login: rc-zb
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

I see. I'd forgotten that `patchPhase` is more likely to be overridden than `buildPhase` and `installPhase`, whose controlling attributes only suit for `make` based scripts.
