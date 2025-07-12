From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kaidan: 0.11.0 -> 0.12.2
Date: Sat, 12 Jul 2025 03:27:41 +0000
Message-ID: <424425.rc2202281149@nixpkgs.nixlore.dev>
In-Reply-To: <424425.rc2202271432@nixpkgs.nixlore.dev>
References: <424425@nixpkgs.nixlore.dev> <424425.rc2202271432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424425#discussion_r2202281149
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/kquickimageedit/default.nix b/pkgs/development/libraries/kquickimageedit/default.nix
> @@ -3,35 +3,39 @@
> [...]
>  
> -  nativeBuildInputs = [ extra-cmake-modules ];
> +  nativeBuildInputs = [
> +    extra-cmake-modules
> +  ];
> +
>    buildInputs = [
> +    kdePackages.kirigami

`kdePackages.kirigami` is a Qt 6 library and is only added to `kdePackages.kquickimageedit` which is also in Qt 6; the expression for `libsForQt5.kquickimageedit` remains unchanged.
