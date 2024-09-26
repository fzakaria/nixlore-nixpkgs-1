From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] cargo-tauri.hook: init
Date: Thu, 26 Sep 2024 07:09:58 +0000
Message-ID: <335751.rc1776503251@nixpkgs.nixlore.dev>
In-Reply-To: <335751.patch.f70fb77ea187@nixpkgs.nixlore.dev>
References: <335751@nixpkgs.nixlore.dev> <335751.patch.f70fb77ea187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335751#discussion_r1776503251
X-GitHub-Login: Scrumplex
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

Could you generate this patch by running `cargo update time` instead? That should reduce the size of the patch I think
