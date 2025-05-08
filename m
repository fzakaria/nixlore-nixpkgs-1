From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_rustPlatform.importCargoLock:_prevent_failure_l?= =?utf-8?q?inking_to_crates_that_=E2=80=A6?=
Date: Thu, 08 May 2025 08:03:53 +0000
Message-ID: <405158.rc2079132352@nixpkgs.nixlore.dev>
In-Reply-To: <405158.patch.f00717a685f4@nixpkgs.nixlore.dev>
References: <405158@nixpkgs.nixlore.dev> <405158.patch.f00717a685f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405158#discussion_r2079132352
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/import-cargo-lock.nix b/pkgs/build-support/rust/import-cargo-lock.nix
> @@ -304,16 +304,24 @@ let
> [...]
>                fi
> +              # In monorepos, it's possible to have multiple crates with the
> +              # same name, pointing at potentially different versions. As such,
> +              # link the only top definition, but collect config from all (done
> +              # above).
> +              outCrate=$out/$(basename "$crate" | cut -c 34-)
> +              if [ -e $outCrate ]; then
> +                echo "Warning: $out/$(basename "$crate" | cut -c 34-) already exists, not overwriting it"

This is just the value of `$outCrate`:

```suggestion
                echo "Warning: $outCrate already exists, not overwriting it"
```
