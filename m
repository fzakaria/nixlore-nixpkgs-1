From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rustPlatform.buildRustPackage: don't pass down useFetchCargoVendor
Date: Tue, 01 Jul 2025 21:41:17 +0000
Message-ID: <421563.rc2178588382@nixpkgs.nixlore.dev>
In-Reply-To: <421563.patch.90f01acc6c78@nixpkgs.nixlore.dev>
References: <421563@nixpkgs.nixlore.dev> <421563.patch.90f01acc6c78@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421563#discussion_r2178588382
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hd/hdr10plus/package.nix b/pkgs/by-name/hd/hdr10plus/package.nix
> @@ -23,12 +23,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
>  
> -  inherit (hdr10plus_tool)
> -    src
> -    useFetchCargoVendor
> -    cargoDeps
> -    cargoHash
> -    ;
> +  inherit (hdr10plus_tool) src cargoDeps cargoHash;

(Just for my sake: adding `useFetchCargoVendor` to `excludeDrvArgNames` makes it so that this doesn't eval, or was this done just as a general noop cleanup?)
