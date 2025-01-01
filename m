From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rust: fix splicing for rust hooks
Date: Wed, 01 Jan 2025 04:28:59 +0000
Message-ID: <369424.rc1900319601@nixpkgs.nixlore.dev>
In-Reply-To: <369424.patch.db4cf6cb1dd0@nixpkgs.nixlore.dev>
References: <369424@nixpkgs.nixlore.dev> <369424.patch.db4cf6cb1dd0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369424#discussion_r1900319601
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/make-rust-platform.nix b/pkgs/development/compilers/rust/make-rust-platform.nix
> @@ -17,59 +18,64 @@
> [...]
> -      cargoBuildHook
> -      cargoCheckHook
> -      cargoInstallHook
> -      cargoNextestHook
> -      cargoSetupHook
> -      fetchCargoTarball
> -      fetchCargoVendor
> -      importCargoLock

This was the root cause of the inconsistency. Since these hooks were consumed directly in their non-spliced form here, they did not get their platform shifts applied inside buildRustPackage, which made the hooks behave differently here than in other packages where they were consumed via `rustPlatform.xxx`.
