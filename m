From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bpftrace: 0.21.2 -> 0.21.3, fix broken build
Date: Fri, 03 Jan 2025 05:16:04 +0000
Message-ID: <369546.rc1901474027@nixpkgs.nixlore.dev>
In-Reply-To: <369546.rc1900087051@nixpkgs.nixlore.dev>
References: <369546@nixpkgs.nixlore.dev> <369546.rc1900087051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369546#discussion_r1901474027
X-GitHub-Login: illustris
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

No, this is intentional. This will only replace `MAX_LLVM_MAJOR` with 19 if it is 18, and not fail otherwise.
