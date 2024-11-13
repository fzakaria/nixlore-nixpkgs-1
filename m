From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] anyrun: mark darwin unsupported
Date: Wed, 13 Nov 2024 01:00:52 +0000
Message-ID: <355557.rc1839114070@nixpkgs.nixlore.dev>
In-Reply-To: <355557.r2431281440@nixpkgs.nixlore.dev>
References: <355557@nixpkgs.nixlore.dev> <355557.r2431281440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355557#discussion_r1839114070
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/autoraise/package.nix b/pkgs/by-name/au/autoraise/package.nix
> @@ -44,6 +44,7 @@ stdenv.mkDerivation rec {
>      license = lib.licenses.gpl3Only;
>      maintainers = with lib.maintainers; [ nickhu ];
>      mainProgram = "autoraise";
> -    platforms = lib.platforms.darwin;
> +    # platforms = lib.platforms.darwin;
> +    broken = stdenv.hostPlatform.isDarwin; # Bug: #355504

Could you link to the actual issue or make note of why this needs to be marked broken instead of being fixed.
