From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] enry: init at 1.3.0
Date: Mon, 30 Jun 2025 22:59:15 +0000
Message-ID: <421357.rc2176113740@nixpkgs.nixlore.dev>
In-Reply-To: <421357.patch.5b2aee74c200@nixpkgs.nixlore.dev>
References: <421357@nixpkgs.nixlore.dev> <421357.patch.5b2aee74c200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421357#discussion_r2176113740
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/en/enry/package.nix b/pkgs/by-name/en/enry/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +  versionCheckHook,
> +  writeScript,
> +}:
> +
> +let
> +  commitHash = "f10711437bfbb25b15506eb69dde24bb7decd222"; # matches tag release
> +in
> +buildGoModule rec {

nit: I think it might be preferable to have `finalAttrs` here instead of `rec`

`finalAttrs` will recursively propagate overridden attributes like `version` (except for goModules, apparently), but `rec` won't. This wasn't immediately obvious, but I actually pulled out the repl and tried both to reach this conclusion. I suspect this is why the [documentation](https://github.com/NixOS/nixpkgs/blob/0c7cd54af82bf7c51927fcb248869e62c8092a18/doc/languages-frameworks/go.section.md?plain=1#L16) prefers `finalAttrs`. I wish this was explicitly documented somewhere.
