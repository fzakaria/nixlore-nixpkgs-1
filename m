From: "Twey" <Twey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] plover: unbork and move to by-name
Date: Wed, 30 Jul 2025 17:17:18 +0000
Message-ID: <419593.rc2243377719@nixpkgs.nixlore.dev>
In-Reply-To: <419593.rc2243341837@nixpkgs.nixlore.dev>
References: <419593@nixpkgs.nixlore.dev> <419593.rc2243341837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419593#discussion_r2243377719
X-GitHub-Login: Twey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/plover-dev/package.nix b/pkgs/by-name/pl/plover-dev/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +      pyside6
> +      # Replacement for missing pyside6-essentials tools
> +      (writeShellScriptBin "pyside6-uic" ''
> +        exec ${qtbase}/libexec/uic -g python "$@"
> +      '')
> +      (writeShellScriptBin "pyside6-rcc" ''
> +        exec ${qtbase}/libexec/rcc -g python "$@"
> +      '')

That was decided to be preferable to having a separate `pyside6-essentials` package: https://github.com/NixOS/nixpkgs/pull/269569#issuecomment-2105739225
