From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gbenchmark: 1.8.5 -> 1.9.0, disable `-Werror`, tweaks
Date: Tue, 01 Oct 2024 14:20:58 +0000
Message-ID: <345705.rc1782958945@nixpkgs.nixlore.dev>
In-Reply-To: <345705.rc1782940478@nixpkgs.nixlore.dev>
References: <345705@nixpkgs.nixlore.dev> <345705.rc1782940478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345705#discussion_r1782958945
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gbenchmark/default.nix b/pkgs/development/libraries/gbenchmark/default.nix
> @@ -2,32 +2,40 @@
> [...]
> -    chmod -R u+w googletest
> -
> -    # https://github.com/google/benchmark/issues/1396
> -    substituteInPlace cmake/benchmark.pc.in \
> -      --replace '$'{prefix}/@CMAKE_INSTALL_LIBDIR@ @CMAKE_INSTALL_FULL_LIBDIR@ \
> -      --replace '$'{prefix}/@CMAKE_INSTALL_INCLUDEDIR@ @CMAKE_INSTALL_FULL_INCLUDEDIR@
> -  '';
> +    cp -r --no-preserve=mode ${gtest.src} googletest

Good point. Dropped that commit.
