From: "aos" <aos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.llm-anthropic: 0.14.1 -> 0.15.1
Date: Fri, 21 Mar 2025 05:51:05 +0000
Message-ID: <391000.rc2006891803@nixpkgs.nixlore.dev>
In-Reply-To: <391000.rc2006768022@nixpkgs.nixlore.dev>
References: <391000@nixpkgs.nixlore.dev> <391000.rc2006768022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391000#discussion_r2006891803
X-GitHub-Login: aos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/llm-anthropic/default.nix b/pkgs/development/python-modules/llm-anthropic/default.nix
> @@ -30,22 +30,15 @@ buildPythonPackage rec {
> [...]
>      pytest-asyncio
>      pytest-recording
> +    writableTmpDirAsHomeHook
>    ];
>  
>    pythonImportsCheck = [ "llm_anthropic" ];
>  
> -  passthru.updateScript = nix-update-script { };

Python build system (`buildPythonPackage`) already includes an `updateScript`: https://github.com/NixOS/nixpkgs/blob/98badb5358b743bee2b418506b98d77439cdbc57/pkgs/development/interpreters/python/mk-python-derivation.nix#L408
