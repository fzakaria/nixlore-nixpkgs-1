From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Lomiri shell package, modules & tests: init
Date: Tue, 12 Mar 2024 12:56:02 +0000
Message-ID: <292872.rc1521417341@nixpkgs.nixlore.dev>
In-Reply-To: <292872.rc1521407705@nixpkgs.nixlore.dev>
References: <292872@nixpkgs.nixlore.dev> <292872.rc1521407705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292872#discussion_r1521417341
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

When I last fiddled with this ~ a year ago, using regular snowflake svg didn't work correctly / looked broken in this context. I'll take another look at it.
