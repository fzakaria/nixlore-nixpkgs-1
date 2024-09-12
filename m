From: "JasmineLowen" <JasmineLowen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rerun: 0.13.0 -> 0.18.2
Date: Thu, 12 Sep 2024 11:52:04 +0000
Message-ID: <334854.rc1756707637@nixpkgs.nixlore.dev>
In-Reply-To: <334854.rc1756656327@nixpkgs.nixlore.dev>
References: <334854@nixpkgs.nixlore.dev> <334854.rc1756656327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334854#discussion_r1756707637
X-GitHub-Login: JasmineLowen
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

Yeah makes, I [created an issue upstream](https://github.com/rerun-io/rerun/issues/7411) to let them decide how to handle that. Maybe there's another workaround.
