From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tmux-sessionizer: 0.4.0-unstable-2024-02-06 -> 0.4.2
Date: Mon, 25 Mar 2024 14:05:25 +0000
Message-ID: <298913.rc1537653776@nixpkgs.nixlore.dev>
In-Reply-To: <298913.patch.16b48915aabb@nixpkgs.nixlore.dev>
References: <298913@nixpkgs.nixlore.dev> <298913.patch.16b48915aabb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298913#discussion_r1537653776
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/tmux-sessionizer/default.nix b/pkgs/tools/misc/tmux-sessionizer/default.nix
> @@ -7,28 +7,29 @@
> [...]
> -}: let
> +}:
> +let
>  
>    name = "tmux-sessionizer";
> -  # v0.4.1 is not released yet, but v0.4.0 has version discrepancy between Cargo.toml and Cargo.lock and does not build
> -  version = "0.4.0-unstable-2024-02-06";
> +  version = "v0.4.2";

There's a v0.4.3 tag (the release workflow failed, so there's no github release for it.)
For v0.4.2, the Cargo.toml and Cargo.lock weren't updated, so I'd expect `passthru.tests.version` to fail.

See also: https://github.com/jrmoulton/tmux-sessionizer/pull/85
