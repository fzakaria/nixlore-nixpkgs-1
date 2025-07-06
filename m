From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] xen: finish moving to `by-name`; refactor
Date: Sun, 06 Jul 2025 03:30:06 +0000
Message-ID: <406638.rc2187943071@nixpkgs.nixlore.dev>
In-Reply-To: <406638.rc2187769900@nixpkgs.nixlore.dev>
References: <406638@nixpkgs.nixlore.dev> <406638.rc2187769900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406638#discussion_r2187943071
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xe/xen/package.nix b/pkgs/by-name/xe/xen/package.nix
> @@ -36,11 +222,228 @@ buildXenPackage.override { inherit python3Packages; } {
> [...]
> +      ncurses
> +      xz
> +      yajl
> +      zlib
> +      zstd
> +    ]
> +    ++ optionals withFlask [ checkpolicy ]
> +    ++ optionals (versionOlder finalAttrs.version "4.19") [ systemd ];

That's pretty interesting. Makes sense.
