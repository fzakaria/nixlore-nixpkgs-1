From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cargo-tauri.hook: use finalPackage as cargo-tauri
Date: Wed, 23 Oct 2024 20:53:37 +0000
Message-ID: <350002.rc1813549705@nixpkgs.nixlore.dev>
In-Reply-To: <350002.rc1813444896@nixpkgs.nixlore.dev>
References: <350002@nixpkgs.nixlore.dev> <350002.rc1813444896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350002#discussion_r1813549705
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cargo-tauri/package.nix b/pkgs/by-name/ca/cargo-tauri/package.nix
> @@ -12,63 +12,70 @@
> [...]
> -    ];
> -    mainProgram = "cargo-tauri";
> -  };
> -}
> +# We use overrideAttrs, since we can't directly use the finalAttrs pattern with buildRustPackage
> +cargo-tauri.overrideAttrs (
> +  finalAttrs: prevAttrs: {
> +    passthru = {

I don't think there's any reason to have a passthru in two places for the same package.

This `overrideAttrs` is applied before any others.

The problem will instead be what to do with the passthru tests with `cargo-tauri_1`... 
Though handling that would most likely not be the job of the `_2` package. `_1` could probably just `removeAttrs` it or override it to the `_1` example package.
