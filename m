From: "osnyx" <osnyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] [Backport release-24.05] percona: update packages, init 8.4
Date: Tue, 15 Oct 2024 20:20:26 +0000
Message-ID: <346437.rc1801861343@nixpkgs.nixlore.dev>
In-Reply-To: <346437.rc1799541083@nixpkgs.nixlore.dev>
References: <346437@nixpkgs.nixlore.dev> <346437.rc1799541083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346437#discussion_r1801861343
X-GitHub-Login: osnyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/percona-server/8_0.nix b/pkgs/servers/sql/percona-server/8_0.nix
> @@ -14,8 +49,16 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    cmake
> +    pkg-config
> +    makeWrapper
> +    # required for scripts/CMakeLists.txt
> +    coreutils
> +    gnugrep
> +    procps
> +  ] ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [ rpcsvc-proto ];

That's fine, my backport is not holding what it claims to be by mixing in additional changes.

I probably should've avoided the nixfmt, it does not pair too well with other unbackported commits and some further treewide changes. But I am confident that this time I caught them all.
