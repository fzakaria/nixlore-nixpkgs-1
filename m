From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] rustPlatform.fetchCargoVendor: init
Date: Mon, 11 Nov 2024 16:23:07 +0000
Message-ID: <349360.rc1836921506@nixpkgs.nixlore.dev>
In-Reply-To: <349360.rc1836836549@nixpkgs.nixlore.dev>
References: <349360@nixpkgs.nixlore.dev> <349360.rc1836836549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349360#discussion_r1836921506
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/make-rust-platform.nix b/pkgs/development/compilers/rust/make-rust-platform.nix
> @@ -18,9 +18,11 @@ rec {
>      inherit cargo;
>    };
>  
> +  fetchCargoVendor = buildPackages.callPackage ../../../build-support/rust/fetch-cargo-vendor.nix { inherit cargo; };

fetchCargoVendor sounds about right because it's is fetching the crate deps as well as git deps.

`fetchCargoGitDeps` could work but again, we are fetching the crate deps as well.

Let's stick to the original?
