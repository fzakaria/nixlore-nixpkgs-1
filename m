From: "errnoh" <errnoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ZLUDA: init at 3
Date: Thu, 22 Feb 2024 15:00:18 +0000
Message-ID: <288644.rc1499387114@nixpkgs.nixlore.dev>
In-Reply-To: <288644.rc1499275960@nixpkgs.nixlore.dev>
References: <288644@nixpkgs.nixlore.dev> <288644.rc1499275960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288644#discussion_r1499387114
X-GitHub-Login: errnoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zl/zluda/package.nix b/pkgs/by-name/zl/zluda/package.nix

Tried the naive solution of just removing the `time` package trick from the Cargo.toml and changing it to `vergen = "7.5.1"` but that just resulted in:

```
patching file zluda/Cargo.toml
Executing cargoSetupPostPatchHook
Validating consistency between /build/source/Cargo.lock and /build/zluda-3-vendor.tar.gz/Cargo.lock
Finished cargoSetupPostPatchHook
Running phase: updateAutotoolsGnuConfigScriptsPhase
Updating Autotools / GNU config script to a newer upstream version: ./ext/llvm-project/llvm/cmake/config.guess
Running phase: configurePhase
Running phase: buildPhase
error: no matching package found
searched package name: `rustc_version`
perhaps you meant:      rustversion
location searched: registry `crates-io`
required by package `vergen v7.5.1`
    ... which satisfies dependency `vergen = "^7.5.1"` (locked to 7.5.1) of package `zluda v0.0.0 (/build/source/zluda)`
error: builder for '/nix/store/wpchr8jwj2c8w69wsr52awn08lwlpika-zluda-3.drv' failed with exit code 101;
       last 10 log lines:
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Updating Autotools / GNU config script to a newer upstream version: ./ext/llvm-project/llvm/cmake/config.guess
       > Running phase: configurePhase
       > Running phase: buildPhase
       > error: no matching package found
       > searched package name: `rustc_version`
       > perhaps you meant:      rustversion
       > location searched: registry `crates-io`
       > required by package `vergen v7.5.1`
       >     ... which satisfies dependency `vergen = "^7.5.1"` (locked to 7.5.1) of package `zluda v0.0.0 (/build/source/zluda)`
       For full logs, run 'nix log /nix/store/wpchr8jwj2c8w69wsr52awn08lwlpika-zluda-3.drv'.
```

not really that familiar with rust packaging, it seems weirdly common to have errors that something that's available in crates.io not being available for the build. :shrug: 

But this path might be a red herring and not the correct way to approach this.
