From: "hcsch" <hcsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchCargoVendor: git workspace member with source outside of it vendors incorrectly
Date: Wed, 02 Jul 2025 19:45:50 +0000
Message-ID: <421657.c3029119738@nixpkgs.nixlore.dev>
In-Reply-To: <421657@nixpkgs.nixlore.dev>
References: <421657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/421657#issuecomment-3029119738
X-GitHub-Login: hcsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can also reproduce a likely very related issue for a git dependency on tokio. See https://github.com/hcsch/rust_workspace_inheritance_test which I forked from @dtomvan's original MVRE.

The error in my case is the following:
```plain
error: builder for '/nix/store/3q8xl32j9y1nmhmb1fc9mgxkvab27i80-rust_workspace_inheritance_test.drv' failed with exit code 101;
       last 25 log lines:
       > Finished cargoSetupPostPatchHook
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > Running phase: buildPhase
       > Executing cargoBuildHook
       > cargoBuildHook flags: -j 8 --target x86_64-unknown-linux-gnu --offline --profile release
       > error: failed to get `tokio` as a dependency of package `rust_workspace_inheritance_test v0.1.0 (/build/d6j2xhf09vbx4cjzg6jbczp3shcxjfpi-source)`
       >
       > Caused by:
       >   failed to load source for dependency `tokio`
       >
       > Caused by:
       >   Unable to update https://github.com/tokio-rs/tokio.git?rev=tokio-1.46.0#3f1f2685
       >
       > Caused by:
       >   failed to update replaced source https://github.com/tokio-rs/tokio.git?rev=tokio-1.46.0#3f1f2685
       >
       > Caused by:
       >   failed to parse manifest at `/build/rust_workspace_inheritance_test-vendor/tokio-1.46.0/Cargo.toml`
       >
       > Caused by:
       >   error inheriting `lints` from workspace root manifest's `workspace.lints`
       >
       > Caused by:
       >   failed to find a workspace root
       For full logs, run 'nix log /nix/store/3q8xl32j9y1nmhmb1fc9mgxkvab27i80-rust_workspace_inheritance_test.drv'.
```

Here the vendor directory also only includes the crate itself, but not the surrounding workspace, leading to the issue with workspace inherited `Cargo.toml` properties.
