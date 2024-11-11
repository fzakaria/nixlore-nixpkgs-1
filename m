From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] rustPlatform.fetchCargoVendor: init
Date: Mon, 11 Nov 2024 15:18:35 +0000
Message-ID: <349360.rc1836836549@nixpkgs.nixlore.dev>
In-Reply-To: <349360.patch.37ce479c7b1c@nixpkgs.nixlore.dev>
References: <349360@nixpkgs.nixlore.dev> <349360.patch.37ce479c7b1c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349360#discussion_r1836836549
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/make-rust-platform.nix b/pkgs/development/compilers/rust/make-rust-platform.nix
> @@ -18,9 +18,11 @@ rec {
>      inherit cargo;
>    };
>  
> +  fetchCargoVendor = buildPackages.callPackage ../../../build-support/rust/fetch-cargo-vendor.nix { inherit cargo; };

I am still not 100% sure about the name of the fetcher.
Almost every other fetcher is called `fetch*Deps`, and usually output a non-compressed directory.

I was thinking that - after finalizing the design - I could compress the final result into a `.tar.gz`, just like how `fetchCargoTarball` does it.

This wouldn't change the hash, since I'm not talking about the staging directory (the FOD). This means that we could make this change at a later time and not break any hashes.
