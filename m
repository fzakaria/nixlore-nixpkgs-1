From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] av1an: 0.4.3 -> 0.4.4
Date: Fri, 31 Jan 2025 16:27:11 +0000
Message-ID: <370509.rc1937575539@nixpkgs.nixlore.dev>
In-Reply-To: <370509.patch.9546eca07967@nixpkgs.nixlore.dev>
References: <370509@nixpkgs.nixlore.dev> <370509.patch.9546eca07967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370509#discussion_r1937575539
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

Please use `badPlatforms` as it is more suited to disabling specific platforms compared to `broken`.
It gives a clearer error message to the user.
