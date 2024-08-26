From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] importCargoLock: add support for patches
Date: Mon, 26 Aug 2024 21:55:50 +0000
Message-ID: <337538.rc1731869074@nixpkgs.nixlore.dev>
In-Reply-To: <337538@nixpkgs.nixlore.dev>
References: <337538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337538#discussion_r1731869074
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/build-rust-package/default.nix b/pkgs/build-support/rust/build-rust-package/default.nix
> @@ -67,7 +67,7 @@ let
>  
>    cargoDeps =
>      if cargoVendorDir != null then null
> -    else if cargoLock != null then importCargoLock cargoLock
> +    else if cargoLock != null then importCargoLock ({ patches = cargoPatches; } // cargoLock)

https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/wayland/aw-watcher-window-wayland/default.nix uses both `cargoLock` and `cargoPatches`  so I had to remove the automatic passing of patches to prevent IFD.
