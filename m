From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.lua: init at 0-unstable-2025-01-27
Date: Fri, 31 Jan 2025 18:27:25 +0000
Message-ID: <378241.rc1937748566@nixpkgs.nixlore.dev>
In-Reply-To: <378241.r2587500072@nixpkgs.nixlore.dev>
References: <378241@nixpkgs.nixlore.dev> <378241.r2587500072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378241#discussion_r1937748566
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/lua/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/lua/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +  ignoreCompilationError = false;
> +
> +  nativeBuildInputs = [ pkg-config ];
> +
> +  buildInputs = [ lua ];
> +
> +  files = ''(:defaults "lua-core${stdenv.hostPlatform.extensions.sharedLibrary}")'';

```suggestion
  files = ''(:defaults "lua-core.so")'';
```

This should be enough because `.so` is also [supported] on darwin.

If you still want to use `.dylib`, you have to patch upstream `Makefile` because it [hardcodes] `.so`.

[supported]: https://www.gnu.org/software/emacs/manual/html_node/elisp/Dynamic-Modules.html
[hardcodes]: https://github.com/syohex/emacs-lua/blob/501189b5fc069fcead8843b2b0ad510c08de1397/Makefile#L15-L16
