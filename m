From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] stylelint-lsp: fix script launch issue on macOS
Date: Wed, 16 Oct 2024 12:57:49 +0000
Message-ID: <348969.rc1803056453@nixpkgs.nixlore.dev>
In-Reply-To: <348969.patch.77db8699b9f8@nixpkgs.nixlore.dev>
References: <348969@nixpkgs.nixlore.dev> <348969.patch.77db8699b9f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348969#discussion_r1803056453
X-GitHub-Login: gepbird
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

A bit nicer way to do it would be using `wrapProgram`.
For that to work, we also need to mark the source js file as executable.
```suggestion
    chmod a+x $out/lib/${finalAttrs.pname}/dist/index.js
    makeWrapper $out/lib/${finalAttrs.pname}/dist/index.js $out/bin/stylelint-lsp  \
      --prefix "${lib.getExe nodejs}"
```
