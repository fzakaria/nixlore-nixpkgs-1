From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stylelint-lsp: fix script launch issue on macOS
Date: Wed, 16 Oct 2024 20:21:28 +0000
Message-ID: <349120.rc1803750112@nixpkgs.nixlore.dev>
In-Reply-To: <349120.patch.dc55dab2ae3d@nixpkgs.nixlore.dev>
References: <349120@nixpkgs.nixlore.dev> <349120.patch.dc55dab2ae3d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349120#discussion_r1803750112
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stylelint-lsp/package.nix b/pkgs/by-name/st/stylelint-lsp/package.nix
> @@ -41,11 +42,9 @@ stdenvNoCC.mkDerivation (finalAttrs: {
> [...]
> -    echo "
> -      #!${lib.getExe bash}
> -      ${lib.getExe nodejs} $out/lib/${finalAttrs.pname}/dist/index.js \$@
> -    " > $out/bin/stylelint-lsp
> -    chmod +x $out/bin/stylelint-lsp
> +    chmod a+x $out/lib/${finalAttrs.pname}/dist/index.js
> +    makeWrapper $out/lib/${finalAttrs.pname}/dist/index.js $out/bin/stylelint-lsp  \
> +      --prefix PATH : "${lib.getExe nodejs}"

Sorry to bother again with this, but I found an even simpler solution. By adding `nodejs` to `buildInputs` (and removing it from `nativeBuildInputs` as it is redundant), the shebang will be patched automatically in the fixup phase, so manually wrapping the program is not necessary.

```suggestion
    ln -s $out/lib/${finalAttrs.pname}/dist/index.js $out/bin/stylelint-lsp
```
