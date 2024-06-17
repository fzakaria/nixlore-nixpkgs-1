From: "obreitwi" <obreitwi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asfa: init at 0.10.0
Date: Mon, 17 Jun 2024 23:05:34 +0000
Message-ID: <316730.rc1643516777@nixpkgs.nixlore.dev>
In-Reply-To: <316730.rc1642824648@nixpkgs.nixlore.dev>
References: <316730@nixpkgs.nixlore.dev> <316730.rc1642824648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316730#discussion_r1643516777
X-GitHub-Login: obreitwi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/as/asfa/package.nix b/pkgs/by-name/as/asfa/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +    pkg-config
> +  ];
> +
> +  doCheck = false;
> +
> +  postInstall = ''
> +    mkdir -p "$out/man/man1"
> +    help2man -o "$out/man/man1/asfa.1" "$out/bin/asfa"

> create the manpages at postBuild instead of postInstall - yes, do not create them directly at the final output dir;

Turns out help2man hard-codes the name of the supplied binary so you can't replace `$out/bin/asfa` with `cargo run --release --` during the build phase. 

Found no easy & stable way of determining where the build products are stored (the cargo install hook seems to jump through [quite some hoops](https://github.com/NixOS/nixpkgs/blob/7fc3a682e8ae80681af91b84eea9a54583f21543/pkgs/build-support/rust/hooks/cargo-install-hook.sh#L17-L43) which I did not want to couple to).

Hence, the more straight-forward solution is to still create the the manpages in the `postInstall`-hook but then install them via `installManPage`. :+1:
