From: "alerque" <alerque@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] decasify: init at 0.8.0
Date: Sat, 30 Nov 2024 20:06:56 +0000
Message-ID: <355894.rc1864466588@nixpkgs.nixlore.dev>
In-Reply-To: <355894.rc1864031819@nixpkgs.nixlore.dev>
References: <355894@nixpkgs.nixlore.dev> <355894.rc1864031819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355894#discussion_r1864466588
X-GitHub-Login: alerque
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/decasify/package.nix b/pkgs/by-name/de/decasify/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +    url = "https://github.com/alerque/decasify/releases/download/v${finalAttrs.version}/decasify-${finalAttrs.version}.tar.zst";
> +    sha256 = "sha256-HTUAb/yL3H4B/n/Ecd/fDpnTYiqwco/E07sa6pFIIU4=";
> +  };
> +
> +  cargoDeps = rustPlatform.fetchCargoTarball {
> +    inherit (finalAttrs) src;
> +    nativeBuildInputs = [ zstd ];
> +    dontConfigure = true;

Aah, that's making more sense. In that case yes I would definitely suggest that a command `fetchCargTarball` shouldn't be running a configure phase even if it exists. I understand my use of GNU Autotools with Rust projects is a little unusual, but unusual is not wrong and on the flip side I can't think of a single case where a configure script of any kind should be taken into account when figuring the contents of a Cargo sources vendor tarball. In fact in pure Cargo based projects this is never the case either, `cargo fetch` specifically does *not* take into account the current architecture or target triple or any features (all, default, no-std, etc.), it is expected to fetch all possible permutations of dependencies and sort our what gets *used* later in the `cargo build` or `cargo test` or whatever stages when feature flags, platform targets, etc. *can be * specified.
