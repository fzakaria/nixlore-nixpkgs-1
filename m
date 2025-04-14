From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] keepassxc: move to by-name, modernize, fix build on darwin
Date: Mon, 14 Apr 2025 16:05:07 +0000
Message-ID: <398600.rc2042462685@nixpkgs.nixlore.dev>
In-Reply-To: <398600.patch.10303baef489@nixpkgs.nixlore.dev>
References: <398600@nixpkgs.nixlore.dev> <398600.patch.10303baef489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398600#discussion_r2042462685
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ke/keepassxc/package.nix b/pkgs/by-name/ke/keepassxc/package.nix
> @@ -66,26 +61,42 @@ stdenv.mkDerivation rec {
> [...]
> +      (lib.cmakeBool "WITH_XC_X11" false)
> +    ]
> +    ++ lib.optionals (withKeePassFDOSecrets && stdenv.hostPlatform.isLinux) [
> +      (lib.cmakeBool "WITH_XC_FDOSECRETS" true)
> +    ]
> +    ++ lib.optionals (withKeePassYubiKey && stdenv.hostPlatform.isLinux) [
> +      (lib.cmakeBool "WITH_XC_YUBIKEY" true)
> +    ]

Should we change their default values to `stdenv.hostPlatform.isLinux`, and `assert`s that they are only set to `true` on Linux?
