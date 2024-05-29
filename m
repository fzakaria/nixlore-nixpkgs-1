From: "emilytrau" <emilytrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghidra: improve desktop support
Date: Wed, 29 May 2024 02:01:09 +0000
Message-ID: <314779.rc1618076945@nixpkgs.nixlore.dev>
In-Reply-To: <314779.rc1617657260@nixpkgs.nixlore.dev>
References: <314779@nixpkgs.nixlore.dev> <314779.rc1617657260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314779#discussion_r1618076945
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/ghidra/with-extensions.nix b/pkgs/tools/security/ghidra/with-extensions.nix
> @@ -19,10 +21,14 @@ let
> [...]
> +    nativeBuildInputs = [ makeBinaryWrapper ]
> +      ++ lib.optional stdenv.hostPlatform.isDarwin desktopToDarwinBundle;
>      postBuild = ''
>        makeWrapper '${ghidra}/bin/ghidra' "$out/bin/ghidra" \
>          --set NIX_GHIDRAHOME "$out/lib/ghidra/Ghidra"
> +      ln -s ${ghidra}/share $out/share
> +    '' + lib.optionalString stdenv.hostPlatform.isDarwin ''
> +      convertDesktopFiles $prefix

That's right
