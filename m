From: "ImSapphire" <ImSapphire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] corectrl: 1.4.3 -> 1.5.1
Date: Mon, 05 May 2025 18:44:30 +0000
Message-ID: <404436.rc2073982917@nixpkgs.nixlore.dev>
In-Reply-To: <404436.rc2073974043@nixpkgs.nixlore.dev>
References: <404436@nixpkgs.nixlore.dev> <404436.rc2073974043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404436#discussion_r2073982917
X-GitHub-Login: ImSapphire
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

> Are any binaries from these two run at build time? If not, they belong to `buildInputs`

I could remove `polkit` from nativeBuildInputs, that's leftover from some troubleshooting, but I believe `extra-cmake-modules` is supposed to be there - it's also consistent with other packages that require it:
https://github.com/NixOS/nixpkgs/blob/87c9fdb0c16708da7b9a169ba8d7eb6e247bf541/pkgs/applications/maui/buho.nix#L25
https://github.com/NixOS/nixpkgs/blob/460d72b182e8800ae5e301f19953b6c7f9bed7d2/pkgs/by-name/ca/calligraplan/package.nix#L43
