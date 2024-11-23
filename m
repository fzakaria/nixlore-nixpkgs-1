From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: improve prepending and appending derivation arguments in bash code
Date: Sat, 23 Nov 2024 11:26:28 +0000
Message-ID: <357052.rc1855176086@nixpkgs.nixlore.dev>
In-Reply-To: <357052.rc1854662406@nixpkgs.nixlore.dev>
References: <357052@nixpkgs.nixlore.dev> <357052.rc1854662406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357052#discussion_r1855176086
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/webkitgtk/default.nix b/pkgs/development/libraries/webkitgtk/default.nix
> @@ -229,6 +221,12 @@ clangStdenv.mkDerivation (finalAttrs: {
>        "-DUSE_GTK4=OFF"
>      ] ++ lib.optionals (!systemdSupport) [
>        "-DENABLE_JOURNALD_LOG=OFF"
> +    ] ++ lib.optionals (clangStdenv.hostPlatform != clangStdenv.buildPlatform) [
> +      # Ignore gettext in cmake_prefix_path so that find_program doesn't
> +      # pick up the wrong gettext. TODO: Find a better solution for
> +      # this, maybe make cmake not look up executables in
> +      # CMAKE_PREFIX_PATH.

I confirmed that before #318226, removing this would break the build for cross.

When I remove it now, it doesn't break the build anymore. So did that.
