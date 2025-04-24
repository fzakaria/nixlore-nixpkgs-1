From: "michaelBelsanti" <michaelBelsanti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmic-packages: 1.0.0-alpha.6 -> 1.0.0-alpha.7
Date: Thu, 24 Apr 2025 21:51:47 +0000
Message-ID: <401497.rc2059293507@nixpkgs.nixlore.dev>
In-Reply-To: <401497.rc2059189913@nixpkgs.nixlore.dev>
References: <401497@nixpkgs.nixlore.dev> <401497.rc2059189913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401497#discussion_r2059293507
X-GitHub-Login: michaelBelsanti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosmic-files/package.nix b/pkgs/by-name/co/cosmic-files/package.nix
> @@ -72,7 +72,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
>  
>      defaultCargoTestFlags="$cargoTestFlags"
>  
> -    cargoTestFlags="$defaultCargoTestFlags --package cosmic-files"
> +    cargoTestFlags="$defaultCargoTestFlags --package cosmic-files -- \

> Ideally, we want to disable the `runtime` feature of the `compio` crate during tests.

I gave this a try, but compio requires either "io_uring" or "polling" be enabled to build, and the tests fail with both.
