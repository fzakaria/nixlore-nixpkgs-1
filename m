From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] docfd: add fzf support
Date: Sun, 11 Feb 2024 14:46:45 +0000
Message-ID: <287785.rc1485608348@nixpkgs.nixlore.dev>
In-Reply-To: <287785.patch.7786bf7565c5@nixpkgs.nixlore.dev>
References: <287785@nixpkgs.nixlore.dev> <287785.patch.7786bf7565c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287785#discussion_r1485608348
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/docfd/package.nix b/pkgs/by-name/do/docfd/package.nix
> @@ -14,26 +14,24 @@ ocamlPackages.buildDunePackage rec {
>    };
>  
>    nativeBuildInputs = [ python3 dune_3 makeWrapper ];
> -  buildInputs = [ poppler_utils ] ++
> +  buildInputs = [ poppler_utils fzf ] ++

```suggestion
  buildInputs = [ ] ++
```

If these are not linked against, they don't have to be in `buildInputs`, adding them to the wrapper is enough.
