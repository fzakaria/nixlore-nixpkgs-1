From: "growler" <growler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] stylelint-lsp: fix script launch issue on macOS
Date: Wed, 16 Oct 2024 19:22:48 +0000
Message-ID: <348969.rc1803673882@nixpkgs.nixlore.dev>
In-Reply-To: <348969.rc1803056453@nixpkgs.nixlore.dev>
References: <348969@nixpkgs.nixlore.dev> <348969.rc1803056453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348969#discussion_r1803673882
X-GitHub-Login: growler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stylelint-lsp/package.nix b/pkgs/by-name/st/stylelint-lsp/package.nix
> @@ -41,9 +41,9 @@ stdenvNoCC.mkDerivation (finalAttrs: {
> [...]
>      mkdir -p $out/{bin,lib/${finalAttrs.pname}}
>      mv {dist,node_modules} $out/lib/${finalAttrs.pname}
> -    echo "
> -      #!${lib.getExe bash}
> -      ${lib.getExe nodejs} $out/lib/${finalAttrs.pname}/dist/index.js \$@
> +    echo "\
> +    #!${lib.getExe bash}
> +    ${lib.getExe nodejs} $out/lib/${finalAttrs.pname}/dist/index.js \$@

Sorry I screwed up the PR, will close it and fill a new one with a suggested fix.
