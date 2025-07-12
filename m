From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kaidan: 0.11.0 -> 0.12.2
Date: Sat, 12 Jul 2025 03:16:28 +0000
Message-ID: <424425.rc2202271432@nixpkgs.nixlore.dev>
In-Reply-To: <424425.patch.36361138abfe@nixpkgs.nixlore.dev>
References: <424425@nixpkgs.nixlore.dev> <424425.patch.36361138abfe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424425#discussion_r2202271432
X-GitHub-Login: Prince213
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

Looks like this is a Qt6 package, you want to link it to a Qt5 library?  Will qt5compat be enough?
