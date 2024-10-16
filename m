From: "growler" <growler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stylelint-lsp: fix script launch issue on macOS
Date: Wed, 16 Oct 2024 20:46:39 +0000
Message-ID: <349120.rc1803779257@nixpkgs.nixlore.dev>
In-Reply-To: <349120.rc1803750112@nixpkgs.nixlore.dev>
References: <349120@nixpkgs.nixlore.dev> <349120.rc1803750112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349120#discussion_r1803779257
X-GitHub-Login: growler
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

Thank you for guiding me! :)
Updated as suggested and tested.
