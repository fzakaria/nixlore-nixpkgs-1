From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildRustPackage: Build failure if package depends on package in git repo that uses workspace inheritance
Date: Sun, 29 Jun 2025 14:03:12 +0000
Message-ID: <406228.c3016726595@nixpkgs.nixlore.dev>
In-Reply-To: <406228@nixpkgs.nixlore.dev>
References: <406228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/406228#issuecomment-3016726595
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I didn't realize specifying a tag would change how the create was vendored. Is there a reason we can't have this work without a tag field

You can always set `branch = "main"` to get the latest commit on github ([source](https://github.com/Jondolf/avian/blob/097cf33ad141519f2981a22f9b5f611c8f94dfdd/README.md#usage-example):

> ```toml
> # If you want to use the most up-to-date version, you can follow the main branch:
> [dependencies]
> avian3d = { git = "https://github.com/Jondolf/avian", branch = "main" }
> ```

If you want to build that with nix, you need to do the same as is done higher up in this thread and keep an `outputHash` of that tree, since the meaning of `main` changes with each commit pushed to it. See [the proper docs for that.](https://github.com/NixOS/nixpkgs/blob/5ad9913fa2380b7e87049759c88217736c58ed20/doc/languages-frameworks/rust.section.md#importing-a-cargolock-file-importing-a-cargolock-file).

> but It still fails to build due to what appears to be a vendored path issue

Ah, I see. This is a different issue, unrelated to the original one which was testable by letting cargo do dependency resolution, so I didn't let the build finish. This error has to do with the backwards way `avian` defines its crates:
- They split the 2d and 3d features into two separate crates
- But they share the code behind them
- They both live in a directory called `crates`
- They both reference the sibling directory `src`

For some reason, when a crate gets uploaded to crates.io in this manner, cargo automatically resolves the files and includes `src` in the source tarball. See https://crates.io/api/v1/crates/avian2d/0.2.0/download

But nix only includes what is inside of the `crates/avian2d` directory verbatim, losing the original code. This might actually be an issue. Thanks for bringing that up. After looking at the nixpkgs code that fetches cargo dependencies, here's what I think might be the problem:

- In `pkgs/build-support/rust/fetch-cargo-vendor-util.py`, the "almost-entry-point" `create_vendor`, encounters the `git+....` dependency, parses the source metadata, and tries to copy the tree into the final destination though a function called `copy_and_patch_git_crate_subtree`
- `copy_and_patch_git_crate_subtree` in turn calls `find_crate_manifest_in_tree` to find the top level, where `tree` is the directory in which the git checkout lives and `crate-name` is `avian2d`.
- `find_crate_manifest_in_tree` does a glob operation, looking for every `Cargo.toml` in the entire tree. When it finds any of them, the subsequent call to `cargo metadata` seems to always return the same thing for each manifest, since they all belong to the same workspace.
- It then looks whether or not there's a package called `avian2d` available, which it is, and then returns the directory that cargo reports is the root of that __package__ and NOT the __entire workspace__, which is wrong.
- This only causes problems if the code to a workspace crate lies _outside_ of the directory the workspace member is defined in, but here we have a real-world example (with a good reason for it) of that happening...

For demonstration, I've performed the filter `fetch-cargo-vendor-util.py` does manually in my shell:

```ShellSession
$ nix build .#default.cargoDeps.vendorStaging -o result-staging; pushd result-staging/git/5b80901248e8bf72859e1093c4eafb7e7e0c7762

$ cargo metadata --format-version 1 --no-deps --manifest-path Cargo.toml | jq '.packages | map(select(.name == "avian2d")) | .[0].manifest_path'
"/nix/store/zzrz8i1016rq9h7gxl726d6ivbzbxkpj-rust_workspace_inheritance_test-vendor-staging/git/5b80901248e8bf72859e1093c4eafb7e7e0c7762/crates/avian2d/Cargo.toml"

$ cargo metadata --format-version 1 --no-deps --manifest-path Cargo.toml | jq '.workspace_root'
"/nix/store/zzrz8i1016rq9h7gxl726d6ivbzbxkpj-rust_workspace_inheritance_test-vendor-staging/git/5b80901248e8bf72859e1093c4eafb7e7e0c7762"
```

Currently investigating how to fix this. Reopening this here since I think it fits under the same issue title.
