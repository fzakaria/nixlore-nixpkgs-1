From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mistral-rs: 0.3.2 -> 0.4.0
Date: Fri, 24 Jan 2025 09:40:49 +0000
Message-ID: <375942.rc1928406069@nixpkgs.nixlore.dev>
In-Reply-To: <375942.patch.950d12c253b7@nixpkgs.nixlore.dev>
References: <375942@nixpkgs.nixlore.dev> <375942.patch.950d12c253b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375942#discussion_r1928406069
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/mistral-rs/package.nix b/pkgs/by-name/mi/mistral-rs/package.nix
> @@ -68,32 +67,26 @@ let
> [...]
>    useFetchCargoVendor = true;
> -  cargoHash = "sha256-USp8siEXVjtkPoCHfQjDYPtgLfNHcy02LSUNdwDbxgs=";
> +  cargoHash = "sha256-Fp/5xQ1ib2TTBSayxR5EDKkk7G+5c1QdnVW+kzcE5Jo=";
> +
> +  # Otherwise, fails with
> +  # failed to get `anyhow` as a dependency of package
> +  postPatch = ''
> +    rm $cargoDepsCopy/llguidance-*/build.rs

nit: `"$cargoDepsCopy"`
