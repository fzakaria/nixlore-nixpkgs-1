From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] corectrl: 1.4.3 -> 1.5.1
Date: Mon, 05 May 2025 18:37:46 +0000
Message-ID: <404436.rc2073974043@nixpkgs.nixlore.dev>
In-Reply-To: <404436.patch.5f7fd26d5a99@nixpkgs.nixlore.dev>
References: <404436@nixpkgs.nixlore.dev> <404436.patch.5f7fd26d5a99@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404436#discussion_r2073974043
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/corectrl/package.nix b/pkgs/by-name/co/corectrl/package.nix
> @@ -18,32 +19,33 @@
> [...]
>  
>    nativeBuildInputs = [
> -    extra-cmake-modules
> -    libsForQt5.wrapQtAppsHook
> +    cmake
> +    pkg-config
> +    polkit
> +    kdePackages.extra-cmake-modules

Are any binaries from these two run at build time? If not, they belong to `buildInputs`
