From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] evcxr: 0.17.0 -> 0.19.0
Date: Sun, 04 May 2025 06:31:10 +0000
Message-ID: <402167.rc2072532637@nixpkgs.nixlore.dev>
In-Reply-To: <402167.rc2072424277@nixpkgs.nixlore.dev>
References: <402167@nixpkgs.nixlore.dev> <402167.rc2072424277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402167#discussion_r2072532637
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/evcxr/default.nix b/pkgs/development/interpreters/evcxr/default.nix
> @@ -55,6 +69,7 @@ rustPlatform.buildRustPackage rec {
>              lib.makeBinPath [
>                cargo
>                gcc
> +              mold # fix fatal error: "unknown command line option: -run"

The current stable toolchain in nixos-24.11 still won't support the 2024 edition, even if we do that, right? I was thinking that we shouldn't backport this to 24.11 since 25.05 isn't that far off, anyways.
