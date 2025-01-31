From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] av1an: 0.4.3 -> 0.4.4
Date: Fri, 31 Jan 2025 21:09:41 +0000
Message-ID: <370509.rc1937984287@nixpkgs.nixlore.dev>
In-Reply-To: <370509.rc1937575539@nixpkgs.nixlore.dev>
References: <370509@nixpkgs.nixlore.dev> <370509.rc1937575539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370509#discussion_r1937984287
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

Yes, I agree. It would be nice to establish some consensus on such things.
I will definitely not block this PR for this detail (I should have made a simple comment, actually).
I still think that `badPlatforms` should be preferred over `broken` for such cases, but you are right: it is not formally stated anywhere.

Thanks for handling the update by the way :)
