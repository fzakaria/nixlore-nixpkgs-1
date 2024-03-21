From: "link2xt" <link2xt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deltatouch: init at 1.4.0
Date: Thu, 21 Mar 2024 14:40:02 +0000
Message-ID: <289642.rc1534052307@nixpkgs.nixlore.dev>
In-Reply-To: <289642.rc1518632425@nixpkgs.nixlore.dev>
References: <289642@nixpkgs.nixlore.dev> <289642.rc1518632425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289642#discussion_r1534052307
X-GitHub-Login: link2xt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/deltatouch/package.nix b/pkgs/by-name/de/deltatouch/package.nix
> @@ -0,0 +1,89 @@
> [...]
> +
> +    substituteInPlace po/CMakeLists.txt \
> +      --replace-fail 'INSTALL_DIR ''${CMAKE_INSTALL_LOCALEDIR}/share/locale' 'INSTALL_DIR ''${CMAKE_INSTALL_LOCALEDIR}'
> +
> +    # Fix import of library dependencies
> +    substituteInPlace plugins/DeltaHandler/CMakeLists.txt \
> +      --replace-fail 'IMPORTED_LOCATION "''${CMAKE_CURRENT_BINARY_DIR}/libdeltachat.so"' 'IMPORTED_LOCATION "${lib.getLib libdeltachat}/lib/libdeltachat.so"' \
> +      --replace-fail 'IMPORTED_LOCATION "''${CMAKE_CURRENT_BINARY_DIR}/libquirc.so.1.2"' 'IMPORTED_LOCATION "${lib.getLib quirc}/lib/libquirc.so.1.0"'

I rebased this PR on top of new `master` with merged #294589 and applied the change.
