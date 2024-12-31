From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bpftrace: 0.21.2 -> 0.21.3, fix broken build
Date: Tue, 31 Dec 2024 12:21:07 +0000
Message-ID: <369546.rc1900087051@nixpkgs.nixlore.dev>
In-Reply-To: <369546.patch.8ab44677903d@nixpkgs.nixlore.dev>
References: <369546@nixpkgs.nixlore.dev> <369546.patch.8ab44677903d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369546#discussion_r1900087051
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bp/bpftrace/package.nix b/pkgs/by-name/bp/bpftrace/package.nix
> @@ -52,31 +52,15 @@ stdenv.mkDerivation rec {
> [...]
> -      name = "kheaders-not-found-message-only-on-error.patch";
> -      url = "https://github.com/bpftrace/bpftrace/pull/3265.patch";
> -      hash = "sha256-8AICMzwq5Evy9+hmZhFjccw/HmgZ9t+YIoHApjLv6Uc=";
> -      excludes = [ "CHANGELOG.md" ];
> -    })
> -  ];
> +  postPatch = ''
> +    substituteInPlace CMakeLists.txt --replace "set(MAX_LLVM_MAJOR 18)" "set(MAX_LLVM_MAJOR 19)"

confirmed that's all that's needed here:
https://github.com/bpftrace/bpftrace/pull/3433

so, ok with me.
