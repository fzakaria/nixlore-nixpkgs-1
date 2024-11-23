From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] warp: 0.7.0 -> 0.8.0
Date: Sat, 23 Nov 2024 05:44:20 +0000
Message-ID: <358325.rc1855091263@nixpkgs.nixlore.dev>
In-Reply-To: <358325.patch.71527f55cd78@nixpkgs.nixlore.dev>
References: <358325@nixpkgs.nixlore.dev> <358325.patch.71527f55cd78@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358325#discussion_r1855091263
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/warp/package.nix b/pkgs/by-name/wa/warp/package.nix
> @@ -18,39 +18,28 @@
> [...]
> -
>    postPatch = ''
>      patchShebangs build-aux
>    '';
>  
> -  cargoDeps = rustPlatform.fetchCargoTarball {
> -    inherit src patches;
> +  cargoDeps = rustPlatform.fetchCargoVendor {

@TomaSajt Thanks for `fetchCargoVendor`! For some reason `fetchCargoTarball` fails to copy the `license-list-data` directory from the license crate.
