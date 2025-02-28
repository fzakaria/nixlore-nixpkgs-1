From: "wrvsrx" <wrvsrx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wemeet: init at 3.19.2.400
Date: Fri, 28 Feb 2025 07:01:26 +0000
Message-ID: <379095.rc1974908179@nixpkgs.nixlore.dev>
In-Reply-To: <379095.rc1973724521@nixpkgs.nixlore.dev>
References: <379095@nixpkgs.nixlore.dev> <379095.rc1973724521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379095#discussion_r1974908179
X-GitHub-Login: wrvsrx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/wemeet/package.nix b/pkgs/by-name/we/wemeet/package.nix
> @@ -0,0 +1,250 @@
> [...]
> +      runHook preBuild
> +      read -ra openssl_args < <(pkg-config --libs openssl)
> +      read -ra libpulse_args < <(pkg-config --cflags --libs libpulse)
> +      # Comment out `-D WRAP_FORCE_SINK_HARDWARE` to disable the patch that forces wemeet detects sink as hardware sink
> +      $CC $CFLAGS -Wall -Wextra -fPIC -shared \
> +        "''${openssl_args[@]}" "''${libpulse_args[@]}" \
> +        -o libwemeetwrap.so wrap.c -D WRAP_FORCE_SINK_HARDWARE
> +      runHook postBuild

Done.
