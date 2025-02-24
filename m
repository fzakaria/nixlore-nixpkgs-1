From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildRustCrate: make default value for codegenUnits configurable
Date: Mon, 24 Feb 2025 08:51:52 +0000
Message-ID: <383716.c2677765386@nixpkgs.nixlore.dev>
In-Reply-To: <383716@nixpkgs.nixlore.dev>
References: <383716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383716#issuecomment-2677765386
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As of now, `buildRustCrate` defaults to using a single [codegen unit](https://doc.rust-lang.org/rustc/codegen-options/index.html#codegen-units) per crate, which is far off from what cargo is doing:
> 
> > The default value, if not specified, is 16 for non-incremental builds. For incremental builds the default is 256 which allows caching to be more granular.
> 
> Before debating whether the value itself should be increased, we should at least make it easy to override this for all crates at once, by introducing a parameter `defaultCodegenUnits`. In its current state, the `codegenUnits` parameter must be overriden per crate to increase codegen parallelization.

There's already been a bit of a debate on what this should be set to, see https://github.com/NixOS/nixpkgs/issues/130309 (and follow the breadcrumbs from there).

Also see https://discourse.nixos.org/t/crate2nix-setting-codegenunits-for-all-crates/53014/9 for some recent benchmarking.
