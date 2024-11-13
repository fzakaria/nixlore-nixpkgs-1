From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] cargo-tauri: 1.7.1-unstable-2024-08-16 -> 2.1.0
Date: Wed, 13 Nov 2024 07:22:19 +0000
Message-ID: <346277.rc1839637288@nixpkgs.nixlore.dev>
In-Reply-To: <346277.patch.abbaa4be2cd0@nixpkgs.nixlore.dev>
References: <346277@nixpkgs.nixlore.dev> <346277.patch.abbaa4be2cd0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346277#discussion_r1839637288
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cargo-tauri/test-app.nix b/pkgs/by-name/ca/cargo-tauri/test-app.nix
> @@ -5,50 +5,67 @@
> [...]
>  
> -  cargoPatches = [
> -    # https://github.com/NixOS/nixpkgs/issues/332957
> -    ./update-time-crate.patch
> -  ];
> +  postPatch = ''
> +    substituteInPlace $cargoDepsCopy/libappindicator-sys-*/src/lib.rs \
> +      --replace "libayatana-appindicator3.so.1" "${libayatana-appindicator}/lib/libayatana-appindicator3.so.1"

Why are we not patching the final binary instead? I think adding this as a needed library using patchelf would be better
