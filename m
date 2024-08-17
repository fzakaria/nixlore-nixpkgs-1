From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] veloren: fix build on rust 1.80
Date: Sat, 17 Aug 2024 08:15:16 +0000
Message-ID: <335073.rc1720738115@nixpkgs.nixlore.dev>
In-Reply-To: <335073.rc1719654214@nixpkgs.nixlore.dev>
References: <335073@nixpkgs.nixlore.dev> <335073.rc1719654214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335073#discussion_r1720738115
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

It's better to always use ours because upstream doesn't support building with stable rust.
In fact, the lockfiles were already different: probably cargo didn't complain jut because there were no strict constraints on the version numbers of the packages I changed.
