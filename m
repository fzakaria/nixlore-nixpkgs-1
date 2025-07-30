From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] plover: unbork and move to by-name
Date: Wed, 30 Jul 2025 17:13:18 +0000
Message-ID: <419593.rc2243369924@nixpkgs.nixlore.dev>
In-Reply-To: <419593.rc2243341837@nixpkgs.nixlore.dev>
References: <419593@nixpkgs.nixlore.dev> <419593.rc2243341837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419593#discussion_r2243369924
X-GitHub-Login: Pandapip1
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

The `postPatch` is to remove the reference in the pyproject to https://pypi.org/project/PySide6-Essentials/ and isn't really part of the workaround (adding it to `pythonRemoveDeps` should also work but for some reason doesn't). I tried adding a package `pyside6-essentials-stub` but couldn't seem to get it to be detected properly.
