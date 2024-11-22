From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.11] nix-init: fix build on x86_64-darwin
Date: Fri, 22 Nov 2024 09:14:34 +0000
Message-ID: <358052.rc1853571779@nixpkgs.nixlore.dev>
In-Reply-To: <358052.patch.a0666ce970eb@nixpkgs.nixlore.dev>
References: <358052@nixpkgs.nixlore.dev> <358052.patch.a0666ce970eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358052#discussion_r1853571779
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nix-init/package.nix b/pkgs/by-name/ni/nix-init/package.nix
> @@ -34,10 +34,9 @@ rustPlatform.buildRustPackage rec {
>      hash = "sha256-0RLEPVtYnwYH+pMnpO0/Evbp7x9d0RMobOVAqwgMJz4=";
>    };
>  
> -  cargoLock = {
> -    lockFile = ./Cargo.lock;
> -    outputHashes."cargo-0.82.0" = "sha256-1G14vLW3FhLxOWGxuHXcWgb+XXS1vOOyQYKVbrJWlmI=";
> -  };
> +  useFetchCargoVendor = true;

This option is not available on release-24.11

Sorry for triggered this PR with adding label.
