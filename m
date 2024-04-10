From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Lomiri shell package, modules & tests: init
Date: Wed, 10 Apr 2024 13:17:49 +0000
Message-ID: <292872.rc1559422561@nixpkgs.nixlore.dev>
In-Reply-To: <292872.rc1521407705@nixpkgs.nixlore.dev>
References: <292872@nixpkgs.nixlore.dev> <292872.rc1521407705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292872#discussion_r1559422561
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/lomiri/applications/lomiri/default.nix b/pkgs/desktops/lomiri/applications/lomiri/default.nix
> @@ -0,0 +1,288 @@
> [...]
> +    #substituteInPlace plugins/AccountsService/CMakeLists.txt \
> +    #  --replace-fail 'CMAKE_INSTALL_DATADIR' 'CMAKE_INSTALL_FULL_DATADIR'
> +
> +    # NixOS-ify
> +
> +    # Use Nix flake instead of Canonical's Ubuntu logo
> +    rm qml/Launcher/graphics/home.svg
> +    ln -s ${./lomiri-launcher-logo.svg} qml/Launcher/graphics/home.svg

Fixed upstream, updating `nixos-icons` in https://github.com/NixOS/nixpkgs/pull/303068 . Will switch now, and let that propagate via the update.
