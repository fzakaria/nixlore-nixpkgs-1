From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] veloren: fix build on rust 1.80
Date: Sat, 17 Aug 2024 20:23:35 +0000
Message-ID: <335073.rc1720829116@nixpkgs.nixlore.dev>
In-Reply-To: <335073.rc1719654214@nixpkgs.nixlore.dev>
References: <335073@nixpkgs.nixlore.dev> <335073.rc1719654214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335073#discussion_r1720829116
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/veloren/package.nix b/pkgs/by-name/ve/veloren/package.nix
> @@ -50,6 +50,9 @@ rustPlatform.buildRustPackage {
>    ];
>  
>    postPatch = ''
> +    # Use our Cargo.lock

The tagged releases are typically older than the "stable" rust toolchain in Nixpkgs despite veloren being developed for unstable. So, what usually happens is that either veloren or some dependency is using an unstable feature that has been deprecated/changed/removed in the meantime and our rustc with RUSTC_BOOTSTRAP=1 can't build it anymore.

In this case specifically I updated `vek` to a version that wasn't available at the time of veloren release that can be built with rust 1.79.
