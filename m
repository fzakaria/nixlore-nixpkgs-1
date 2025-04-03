From: "guylamar2006" <guylamar2006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bzflag: Move to by-name
Date: Thu, 03 Apr 2025 22:06:34 +0000
Message-ID: <395192.rc2027810201@nixpkgs.nixlore.dev>
In-Reply-To: <395192.rc2023677882@nixpkgs.nixlore.dev>
References: <395192@nixpkgs.nixlore.dev> <395192.rc2023677882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395192#discussion_r2027810201
X-GitHub-Login: guylamar2006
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

@ethancedwards8 Reverted because of eval failure.
