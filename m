From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/ollama: add option for `HSA_OVERRIDE_GFX_VERSION`
Date: Sat, 22 Jun 2024 07:34:51 +0000
Message-ID: <321664.rc1649594224@nixpkgs.nixlore.dev>
In-Reply-To: <321664.patch.00c876544e1e@nixpkgs.nixlore.dev>
References: <321664@nixpkgs.nixlore.dev> <321664.patch.00c876544e1e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321664#discussion_r1649594224
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ol/ollama/package.nix b/pkgs/by-name/ol/ollama/package.nix
> @@ -185,7 +185,8 @@ goBuild ((lib.optionalAttrs enableRocm {
>      mv "$out/bin/ollama" "$out/bin/.ollama-unwrapped"
>      makeWrapper "$out/bin/.ollama-unwrapped" "$out/bin/ollama" ${
>        lib.optionalString enableRocm
> -        ''--set-default HIP_PATH '${rocmPath}' ''} \
> +        ''--set-default HIP_PATH '${rocmPath}' \
> +          --set-default HSA_OVERRIDE_GFX_VERSION 0 ''} \

What does 0 mean here?
