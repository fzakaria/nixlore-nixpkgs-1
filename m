From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport release-24.11] cargo-lambda: move to pkgs/by-name, small refactorings
Date: Sun, 09 Feb 2025 09:10:26 +0000
Message-ID: <380155.rc1948043294@nixpkgs.nixlore.dev>
In-Reply-To: <380155.rc1948039200@nixpkgs.nixlore.dev>
References: <380155@nixpkgs.nixlore.dev> <380155.rc1948039200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380155#discussion_r1948043294
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -7010,9 +7010,8 @@ with pkgs;
>    cargo-inspect = callPackage ../development/tools/rust/cargo-inspect {
>      inherit (darwin.apple_sdk.frameworks) Security;
>    };
> -  cargo-lambda = callPackage ../development/tools/rust/cargo-lambda {
> +  cargo-lambda = callPackage ../by-name/ca/cargo-lambda/package.nix {

That is correct, but see the Zig override right below. As 24.11 is using an older version of cargo-lambda than unstable, and the zig override to zig_0_12 was only set in 24.11 but not in unstable, I assumed it was there for a reason.
