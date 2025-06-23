From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qownnotes: 25.6.2 -> 25.6.4
Date: Mon, 23 Jun 2025 08:51:48 +0000
Message-ID: <419083.rc2161071766@nixpkgs.nixlore.dev>
In-Reply-To: <419083.patch.ed67750e822c@nixpkgs.nixlore.dev>
References: <419083@nixpkgs.nixlore.dev> <419083.patch.ed67750e822c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419083#discussion_r2161071766
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qo/qownnotes/package.nix b/pkgs/by-name/qo/qownnotes/package.nix
> @@ -41,11 +42,13 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      botan3
> +    libgit2
>    ] ++ lib.optionals stdenv.hostPlatform.isLinux [ qt6Packages.qtwayland ];
>  
>    cmakeFlags = [
>      "-DQON_QT6_BUILD=ON"
>      "-DBUILD_WITH_SYSTEM_BOTAN=ON"
> +    "-DBUILD_WITH_LIBGIT2=ON"

Don't we want to make this feature optional until it is no longer experimental?
