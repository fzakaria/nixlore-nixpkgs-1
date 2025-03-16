From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rustPlatform.{fetchCargoVendor,importCargoLock}: fix dereferencing logic
Date: Sun, 16 Mar 2025 15:06:39 +0000
Message-ID: <390171.rc1997639371@nixpkgs.nixlore.dev>
In-Reply-To: <390171.patch.467fcb643dd9@nixpkgs.nixlore.dev>
References: <390171@nixpkgs.nixlore.dev> <390171.patch.467fcb643dd9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390171#discussion_r1997639371
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/fetch-cargo-vendor-util.py b/pkgs/build-support/rust/fetch-cargo-vendor-util.py
> @@ -194,11 +195,37 @@ def find_crate_manifest_in_tree(tree: Path, crate_name: str) -> Path:
> [...]
> +                eprint(f"Failed to resolve symlink, ignoring: {path}")
> +                continue
> +
> +            # Filter out symlinks that point outside of the current crate's base git tree
> +            if not target_path.is_relative_to(git_tree):
> +                ignorelist.append(path_str)
> +                eprint(f"Symlink points outside of the crate's base git tree, ignoring: {path} -> {target_path}")
> +                continue

Is this necessary in your opinion? I think this is helpful because the darwin sandbox might leak some files like this. (e.g. some crate has an symlink to an absolute path that commonly exists on darwin).
