From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] evcxr: 0.17.0 -> 0.19.0
Date: Sat, 03 May 2025 16:25:40 +0000
Message-ID: <402167.rc2072424277@nixpkgs.nixlore.dev>
In-Reply-To: <402167@nixpkgs.nixlore.dev>
References: <402167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402167#discussion_r2072424277
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/evcxr/default.nix b/pkgs/development/interpreters/evcxr/default.nix
> @@ -55,6 +69,7 @@ rustPlatform.buildRustPackage rec {
>              lib.makeBinPath [
>                cargo
>                gcc
> +              mold # fix fatal error: "unknown command line option: -run"

Should we add `rustc` here? If I do `nix-shell -p rustc` on a stable system (where I just built this) I get

```
Error: Compilation failed, but no parsable errors were found. STDERR:
   Compiling ctx v1.0.0 (/tmp/nix-shell-369013-0/.tmpHfJe9H)
error: the crate requires edition 2024, but the latest edition supported by this Rust version is 2021

error: could not compile `ctx` (lib)

Caused by:
  process didn't exit successfully: `/nix/store/4g1n6m09xkfh49zcb0k6hxhzsgkmimad-rustc-wrapper-1.82.0/bin/rustc --crate-name ctx --edition=2024 src/lib.rs --error-format=json --json=diagnostic-rendered-ansi,artifacts,future-incompat --crate-type cdylib --emit=dep-info,link -C opt-level=2 -C embed-bitcode=no -C codegen-units=16 -C debug-assertions=on --check-cfg 'cfg(docsrs,test)' --check-cfg 'cfg(feature, values())' -C metadata=7d6eeb50ddda5e48 -C rpath --out-dir /tmp/nix-shell-369013-0/.tmpHfJe9H/target/x86_64-unknown-linux-gnu/debug/deps --target x86_64-unknown-linux-gnu -C incremental=/tmp/nix-shell-369013-0/.tmpHfJe9H/target/x86_64-unknown-linux-gnu/debug/incremental -C strip=debuginfo -L dependency=/tmp/nix-shell-369013-0/.tmpHfJe9H/target/x86_64-unknown-linux-gnu/debug/deps -L dependency=/tmp/nix-shell-369013-0/.tmpHfJe9H/target/debug/deps -Cprefer-dynamic` (exit status: 1)

STDOUT:{"reason":"build-finished","success":false}
```
