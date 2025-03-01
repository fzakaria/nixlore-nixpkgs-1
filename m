From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.xgrammar: 0.1.11 -> 0.1.14
Date: Sat, 01 Mar 2025 23:42:38 +0000
Message-ID: <386255.rc1976509596@nixpkgs.nixlore.dev>
In-Reply-To: <386255.patch.9225072017ae@nixpkgs.nixlore.dev>
References: <386255@nixpkgs.nixlore.dev> <386255.patch.9225072017ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386255#discussion_r1976509596
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/xgrammar/default.nix b/pkgs/development/python-modules/xgrammar/default.nix
> @@ -1,55 +1,61 @@
> [...]
>  
> -  nativeCheckInputs = [ pytestCheckHook ];
> +  nativeCheckInputs = [
> +    pytestCheckHook
> +    writableTmpDirAsHomeHook
> +  ];
>  
>    preCheck = ''

Can we replace this with `pytestFlagsArray`
