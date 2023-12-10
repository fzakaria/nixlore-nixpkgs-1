From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cinny: 3.1.0 -> 3.2.0
Date: Sun, 10 Dec 2023 02:41:30 +0000
Message-ID: <267754.c1848839413@nixpkgs.nixlore.dev>
In-Reply-To: <267754@nixpkgs.nixlore.dev>
References: <267754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267754#issuecomment-1848839413
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I seem to get the same issue with cinny on master (3.1.0) when i override with my config, but it passed in nixpkgs-review for this PR. However now I get the following error:

Result of `nixpkgs-review pr 267754` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- cinny-desktop

  1 package built:

- cinny
```
cinny-desktop> building '/nix/store/qnsx4aza03chyps1r59a5g73jjvphffy-cinny-desktop-3.2.0.drv'
cinny-desktop> unpacking sources
cinny-desktop> unpacking source archive /nix/store/40yvrkp0q4vm6xxq05s08w3bvb30dzz5-source
cinny-desktop> source root is source/src-tauri
cinny-desktop> Executing cargoSetupPostUnpackHook
cinny-desktop> Finished cargoSetupPostUnpackHook
cinny-desktop> patching sources
cinny-desktop> Executing cargoSetupPostPatchHook
cinny-desktop> Validating consistency between /build/source/src-tauri/Cargo.lock and /build/cargo-vendor-dir/Cargo.lock
cinny-desktop> 427c427
cinny-desktop> < version = "3.2.0"
cinny-desktop> ---
cinny-desktop> > version = "3.2.1"
cinny-desktop> 2936c2936
cinny-desktop> < version = "1.0.107"
cinny-desktop> ---
cinny-desktop> > version = "1.0.108"
cinny-desktop> 2938c2938
cinny-desktop> < checksum = "6b420ce6e3d8bd882e9b243c6eed35dbc9a6110c9769e74b584e0d68d1f20c65"
cinny-desktop> ---
cinny-desktop> > checksum = "3d1c7e3eac408d115102c4c24ad393e0821bb3a5df4d506a80f85f7a742a526b"
cinny-desktop> 
cinny-desktop> ERROR: cargoHash or cargoSha256 is out of date
cinny-desktop> 
cinny-desktop> Cargo.lock is not the same in /build/cargo-vendor-dir
cinny-desktop> 
cinny-desktop> To fix the issue:
cinny-desktop> 1. Set cargoHash/cargoSha256 to an empty string: `cargoHash = "";`
cinny-desktop> 2. Build the derivation and wait for it to fail with a hash mismatch
cinny-desktop> 3. Copy the "got: sha256-..." value back into the cargoHash field
cinny-desktop>    You should have: cargoHash = "sha256-XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX=";
cinny-desktop> 
```
