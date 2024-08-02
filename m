From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] veloren: init at 0.16.0
Date: Fri, 02 Aug 2024 10:06:07 +0000
Message-ID: <267239.rc1701637461@nixpkgs.nixlore.dev>
In-Reply-To: <267239.rc1700509786@nixpkgs.nixlore.dev>
References: <267239@nixpkgs.nixlore.dev> <267239.rc1700509786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267239#discussion_r1701637461
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/veloren/package.nix b/pkgs/by-name/ve/veloren/package.nix
> @@ -0,0 +1,127 @@
> [...]
> +  patches = [
> +    ./fix-on-rust-stable.patch
> +    ./fix-system-assets.patch
> +  ];
> +
> +  postPatch = ''
> +    # Patch cargo dependencies
> +    patch "$cargoDepsCopy/vek-0.15.8/build.rs" '${./fix-vek-on-stable.patch}'

Nah, it's a very ugly hack: it's forcing vek to build in unstable mode, which wouldn't make sense on its own. Why? Because even if we're in rust stable we had set RUSTC_BOOTSTRAP=1 (which is an even bigger hack and highly discouraged) to enable some unstable feature that get us barely far enough to compile veloren.
