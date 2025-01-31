From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] av1an: 0.4.3 -> 0.4.4
Date: Fri, 31 Jan 2025 16:53:31 +0000
Message-ID: <370509.rc1937607806@nixpkgs.nixlore.dev>
In-Reply-To: <370509.rc1937575539@nixpkgs.nixlore.dev>
References: <370509@nixpkgs.nixlore.dev> <370509.rc1937575539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370509#discussion_r1937607806
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/av/av1an-unwrapped/package.nix b/pkgs/by-name/av/av1an-unwrapped/package.nix
> @@ -60,5 +72,7 @@ rustPlatform.buildRustPackage rec {
>      license = lib.licenses.gpl3Only;
>      maintainers = with lib.maintainers; [ getchoo ];
>      mainProgram = "av1an";
> +    # symbol index out of range file '/private/tmp/nix-build-av1an-unwrapped-0.4.4.drv-0/rustcz0anL2/librav1e-ca440893f9248a14.rlib' for architecture x86_64
> +    broken = stdenv.hostPlatform.system == "x86_64-darwin";

`badPlatforms` itself is documented here: https://nixos.org/manual/nixpkgs/unstable/#var-meta-badPlatforms.

The error message starts with
```
       error: Package ‘hello-2.12.1’ in /home/gaetan/nix/nixpkgs/pkgs/by-name/he/hello/package.nix:47 is not available on the requested hostPlatform:
         hostPlatform.config = "x86_64-unknown-linux-gnu"
```
Whereas using `broken` gives:
```
error: Package ‘hello-2.12.1’ in /home/gaetan/nix/nixpkgs/pkgs/by-name/he/hello/package.nix:47 is marked as broken, refusing to evaluate.
```
Which is less specific.

Initially, TristanRoss (not pinging him on purpose) promoted the use of `badPlatforms` over `broken` in the Full Time Nix podcast and explained the motivation.
Since then, most committers I know have switched to it.
