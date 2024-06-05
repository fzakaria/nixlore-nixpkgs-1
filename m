From: "pjungkamp" <pjungkamp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `include_bytes` does not work as expected with`buildRustPackage` for git dependencies
Date: Wed, 05 Jun 2024 08:17:20 +0000
Message-ID: <312122.c2149176154@nixpkgs.nixlore.dev>
In-Reply-To: <312122@nixpkgs.nixlore.dev>
References: <312122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/312122#issuecomment-2149176154
X-GitHub-Login: pjungkamp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why is there both a `cargoSha256` and a `cargoLock` in your derivation? Since `cargoSha256` is incompatible with git dependencies you should remove it. Your `ed22519-dalek` patch to the git version is in the `[[patch.unused]]` section in your `Cargo.lock` your lockfile still uses the non-git version of `ed25519` in it's actual `[[package]]` section. Did you really run `cargo update` on that repo? It should warn you if your patch isn't used at all.

The rest of the derivation is also weird.
- Why are you changing the `buildPhase`? Especially `cargo clean` should not be necessary and all `cargo` commands should include a `--frozen`. I think you should remove your `buildPhase` alltogether.
- Why is `pkg-config` *twice* in your `buildInputs`? It's only invoked at compile time for package discovery and thus belongs into `nativeBuildInputs` and should not be in `buildInputs` at all.

I think the derivation is seriously messed up.

---

**EDIT:**

I was to curious on that error and it's just terrible code.... 

- The `ed25519-dalek` crates.io patch is unused.
- The `outputHashes` for multiple dependencies were out of date.
- `nativeBuildInputs` wasn't used where appropriate.
- The custom `buildPhase` was seriously broken. 

After I rewrote/fixed the `nix/m1-da-light-node.nix` in that project I've gotten to this error:

```console
   Compiling move-prover v0.1.0 (https://github.com/movementlabsxyz/aptos-core?rev=e9b42128f8ed51e90d06beec72d32797693ab66c#e9b42128)
error: couldn't read /build/cargo-vendor-dir/move-prover-0.1.0/src/../../../../aptos-move/framework/src/aptos-natives.bpl: No such file or directory (os error 2)
   --> /build/cargo-vendor-dir/move-prover-0.1.0/src/cli.rs:774:33
    |
774 |                   template_bytes: include_bytes!(
    |  _________________________________^
775 | |                     "../../../../aptos-move/framework/src/aptos-natives.bpl"
776 | |                 )
    | |_________________^
    |
    = note: this error originates in the macro `include_bytes` (in Nightly builds, run with -Z macro-backtrace for more info)

error: could not compile `move-prover` (lib) due to 1 previous error
```

And that is definitely an error in that `move-prover` crate. `move-prover` is part of the git repo of `aptos-core` but isn't part of any workspace. This causes `cargo vendor` to vendor it by itself, but the `include_bytes!` directive is written in a way that expects the `move-prover` crate to be part of that `aptos-core` git repo. Running `cargo build` without the vendoring step builds `move-prover` as part of the original repo and thus works by accident.

This isn't a bug with Nix. It's just a little curious behaviour in `cargo vendor`.

Here's the patch I've used to get to that error: 
[fix-nix-files.patch.txt](https://github.com/user-attachments/files/15594079/fix-nix-files.patch.txt)
