From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlive.withPackages: do not override .out, .all attributes
Date: Sun, 17 Mar 2024 21:13:37 +0000
Message-ID: <296751.rc1527615596@nixpkgs.nixlore.dev>
In-Reply-To: <296751.rc1527615006@nixpkgs.nixlore.dev>
References: <296751@nixpkgs.nixlore.dev> <296751.rc1527615006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296751#discussion_r1527615596
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/build-tex-env.nix b/pkgs/tools/typesetting/tex/texlive/build-tex-env.nix
> @@ -186,9 +185,7 @@ let
>      inherit meta passthru;
>    }).overrideAttrs { outputs = [ outName ]; } // { outputSpecified = true; }));
>  
> -  passthru = lib.optionalAttrs (! __combine) (splitOutputs // {
> -    all = builtins.attrValues splitOutputs;
> -  }) // {
> +  passthru = lib.optionalAttrs (! __combine) splitOutputs // {

Ok, *now* all the fake multi-output code has been removed: `passthru` contains only attributes that are not also outputs of the main derivation below.
