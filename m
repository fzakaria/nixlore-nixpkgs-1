From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] typstPackages: skip build phase
Date: Sun, 11 May 2025 22:38:54 +0000
Message-ID: <405676.rc2083639222@nixpkgs.nixlore.dev>
In-Reply-To: <405676.rc2083291891@nixpkgs.nixlore.dev>
References: <405676@nixpkgs.nixlore.dev> <405676.rc2083291891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405676#discussion_r2083639222
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-typst-package.nix b/pkgs/build-support/build-typst-package.nix
> @@ -40,6 +40,8 @@ lib.extendMkDerivation {
>      {
>        name = "typst-package-${finalAttrs.pname}-${finalAttrs.version}";
>  
> +      dontUnpack = true;

Wow, my mind filled in `dontBuild`, so I didn't catch that. Good stuff
