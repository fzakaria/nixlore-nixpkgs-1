From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bzflag: Move to by-name
Date: Tue, 01 Apr 2025 21:06:17 +0000
Message-ID: <395192.rc2023677882@nixpkgs.nixlore.dev>
In-Reply-To: <395192.patch.483c48d27ba5@nixpkgs.nixlore.dev>
References: <395192@nixpkgs.nixlore.dev> <395192.patch.483c48d27ba5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395192#discussion_r2023677882
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bz/bzflag/package.nix b/pkgs/by-name/bz/bzflag/package.nix
> @@ -34,16 +34,19 @@ stdenv.mkDerivation rec {
> [...]
> -    ];
> +    ++ lib.optionals stdenv.hostPlatform.isDarwin (
> +      with darwin.apple_sdk.frameworks;
> +      [
> +        Carbon
> +        CoreServices
> +      ]
> +    );

you may be able to completely remove them now. I can test it on my darwin system.
