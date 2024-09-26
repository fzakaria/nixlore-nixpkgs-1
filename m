From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] cargo-tauri.hook: init
Date: Thu, 26 Sep 2024 19:14:08 +0000
Message-ID: <335751.rc1777616448@nixpkgs.nixlore.dev>
In-Reply-To: <335751.rc1776503251@nixpkgs.nixlore.dev>
References: <335751@nixpkgs.nixlore.dev> <335751.rc1776503251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335751#discussion_r1777616448
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cargo-tauri/test-app.nix b/pkgs/by-name/ca/cargo-tauri/test-app.nix
> @@ -0,0 +1,60 @@
> [...]
> +
> +  # Basic example provided by upstream
> +  sourceRoot = "${src.name}/examples/workspace";
> +
> +  cargoPatches = [
> +    # https://github.com/NixOS/nixpkgs/issues/332957
> +    ./update-time-crate.patch
> +  ];

Horrifyingly, this *was* generated with `cargo update time`; this lockfile is just very out of date.

But thankfully I don't think it'll be a permanent addition, as Tauri v2's examples now provide lockfiles in other examples (namely the `api` example, which is unusable for this case in v1)
