From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rerun: 0.13.0 -> 0.18.2
Date: Thu, 12 Sep 2024 11:16:34 +0000
Message-ID: <334854.rc1756656327@nixpkgs.nixlore.dev>
In-Reply-To: <334854.patch.ffa38763a06d@nixpkgs.nixlore.dev>
References: <334854@nixpkgs.nixlore.dev> <334854.patch.ffa38763a06d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334854#discussion_r1756656327
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/rerun/package.nix b/pkgs/by-name/re/rerun/package.nix
> @@ -105,13 +101,8 @@ rustPlatform.buildRustPackage rec {
> [...]
> -    "-p"
> -    "rerun"
> -    "--workspace"
> -    "--exclude=crates/rerun/src/lib.rs"
> -  ];
> -
> +  # The path in `build.rs` is wrong for some reason, so we patch it to make the passthru tests work
> +  patches = [ ./passthru.patch ];

Not sure "passthru" is the right name for this, as it's a Nixpkgs concept that's something to do with the package.  Maybe "tests.patch"?

Also, if this is wrong, should it be fixed upstream?
