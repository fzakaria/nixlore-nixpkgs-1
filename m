From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rpm: fix build on Darwin
Date: Fri, 11 Oct 2024 22:52:04 +0000
Message-ID: <346967.rc1797480739@nixpkgs.nixlore.dev>
In-Reply-To: <346967.patch.718741995339@nixpkgs.nixlore.dev>
References: <346967@nixpkgs.nixlore.dev> <346967.patch.718741995339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346967#discussion_r1797480739
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/rpm/default.nix b/pkgs/tools/package-management/rpm/default.nix
> @@ -92,9 +115,6 @@ stdenv.mkDerivation rec {
>      license = with licenses; [ gpl2Plus lgpl21Plus ];
>      description = "RPM Package Manager";
>      maintainers = with maintainers; [ copumpkin ];
> -    platforms = platforms.linux;
> -    # Support for darwin was removed in https://github.com/NixOS/nixpkgs/pull/196350.
> -    # This can be re-enables for apple_sdk.version >= 13.0.
> -    badPlatforms = platforms.darwin;
> +    platforms = platforms.linux ++ platforms.darwin;

BTW, I’m guessing this can be `platforms.unix`.
