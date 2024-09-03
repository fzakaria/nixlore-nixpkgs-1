From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] slither-analyzer: 0.10.3 -> 0.10.4 | python312Packages.web3: 6.5.0 -> 6.20.3 | python312Packages.pyunormalize: init at 15.1.0 | python312Packages.prettytable: 3.10.1 -> 3.10.2
Date: Tue, 03 Sep 2024 16:31:36 +0000
Message-ID: <337542.rc1742359192@nixpkgs.nixlore.dev>
In-Reply-To: <337542.rc1742003502@nixpkgs.nixlore.dev>
References: <337542@nixpkgs.nixlore.dev> <337542.rc1742003502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337542#discussion_r1742359192
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sl/slither-analyzer/package.nix b/pkgs/by-name/sl/slither-analyzer/package.nix
> @@ -1,45 +1,40 @@
> [...]
> -  web3,
>    withSolc ? false,
>    testers,
> -  slither-analyzer,
>  }:
>  
> -buildPythonPackage rec {
> +python3Packages.buildPythonApplication rec {

Yeah, looks like it should remain in `python-modules` with a `toPythonApplication` in `all-packages.nix`

https://github.com/search?q=lang%3Apython+%2Fimport.%2Bslither%2F+NOT+is%3Afork&type=code
