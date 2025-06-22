From: "jennydaman" <jennydaman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] httplz: 1.13.2 -> 2.5.0
Date: Sun, 22 Jun 2025 19:06:02 +0000
Message-ID: <418861.rc2160433695@nixpkgs.nixlore.dev>
In-Reply-To: <418861.rc2160263297@nixpkgs.nixlore.dev>
References: <418861@nixpkgs.nixlore.dev> <418861.rc2160263297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418861#discussion_r2160433695
X-GitHub-Login: jennydaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ht/httplz/package.nix b/pkgs/by-name/ht/httplz/package.nix
> @@ -11,16 +11,17 @@
> [...]
> +    repo = "http";
> +    rev = "v${version}";
> +    hash = "sha256-qinhdpm9eaTdpUk4ZZLaH1D/CZ22k4RisHu8clZCEGo=";
>    };
>  
> -  useFetchCargoVendor = true;
> -  cargoHash = "sha256-DXSHaiiIRdyrlX4UYPFD3aTAv65k3x/PU2VW047odH0=";
> +  cargoPatches = [ ./cargo-lock.patch ];

Could you elaborate?

If I try setting `cargoLock.lockFile = ./Cargo.lock;`, I get an error and suggestion:

```
> Validating consistency between /build/source/Cargo.lock and /build/cargo-vendor-dir/Cargo.lock
> /nix/store/ibx4jfwlhjg4g0s6rrxrpaxa3ka8ns4m-diffutils-3.12/bin/diff: /build/source/Cargo.lock: No such file or directory
> ERROR: Missing Cargo.lock from src. Expected to find it at: /build/source/Cargo.lock
> Hint: You can use the cargoPatches attribute to add a Cargo.lock manually to the build.
```
