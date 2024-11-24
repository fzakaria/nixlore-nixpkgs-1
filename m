From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freebsd: Add support for aarch64
Date: Sun, 24 Nov 2024 03:12:50 +0000
Message-ID: <358053.rc1855339034@nixpkgs.nixlore.dev>
In-Reply-To: <358053.rc1855229838@nixpkgs.nixlore.dev>
References: <358053@nixpkgs.nixlore.dev> <358053.rc1855229838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358053#discussion_r1855339034
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/include/package.nix b/pkgs/os-specific/bsd/freebsd/pkgs/include/package.nix
> @@ -10,11 +11,15 @@ mkDerivation {
> [...]
> +    [
> +      "contrib/libc-vis"
> +      "etc/mtree/BSD.include.dist"
> +      "sys"
> +    ]
> +    ++ lib.optionals stdenv.isAarch64 [
> +      "lib/msun/arm"
> +    ];

The issue is specifically around `nixos-install`: evaluation of filesets gives inconsistent results with the chroot store used by `nixos-install` due to a Nix evaluation bug, so any fileset‐using package is messed up in an installer context. If that doesn’t apply to the stuff you’re doing here then great! Just wanted to flag it up as a potential issue.
