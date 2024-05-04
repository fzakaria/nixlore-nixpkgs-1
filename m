From: "apraga" <apraga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dragmap: init at 1.3.0
Date: Sat, 04 May 2024 22:41:12 +0000
Message-ID: <309006.rc1590174751@nixpkgs.nixlore.dev>
In-Reply-To: <309006.rc1590009716@nixpkgs.nixlore.dev>
References: <309006@nixpkgs.nixlore.dev> <309006.rc1590009716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309006#discussion_r1590174751
X-GitHub-Login: apraga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dr/dragmap/package.nix b/pkgs/by-name/dr/dragmap/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +  # https://github.com/Illumina/DRAGMAP/issues/63
> +  patches = [ ./cstdint.patch ];
> +
> +  GTEST_INCLUDEDIR = "${gtest.dev}/include";
> +  CPPFLAGS = "-I ${boost.dev}/include";
> +  LDFLAGS = "-L ${boost.out}/lib";
> +
> +  installPhase = ''

We need to override installphase as not all content of release/ should be copied.
