From: "bryango" <bryango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargoSetupHook: set cargo target linker via env
Date: Mon, 24 Mar 2025 09:13:36 +0000
Message-ID: <389204.c2747399141@nixpkgs.nixlore.dev>
In-Reply-To: <389204@nixpkgs.nixlore.dev>
References: <389204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389204#issuecomment-2747399141
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `tectonic` attempts to replace `gcc` with `clang`, and it seems the `setEnv` introduced in #386191 breaks this (with `gcc` used again).
> 
> https://github.com/NixOS/nixpkgs/blob/1e5b653dff12029333a6546c11e108ede13052eb/pkgs/by-name/te/tectonic-unwrapped/package.nix#L24-L28

Yes, this is related! In particular, what would be the preferred way to select a specific `stdenv` (e.g. the clang toolchain) for `buildRustPackage`? The hack we used above :point_up: no longer works since #386191. Context: the specified stdenv toolchain is used by cargo build.rs to produce vendored c(++) libraries.
