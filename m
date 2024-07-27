From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: dooit
Date: Sat, 27 Jul 2024 21:48:45 +0000
Message-ID: <330380.c2254262585@nixpkgs.nixlore.dev>
In-Reply-To: <330380@nixpkgs.nixlore.dev>
References: <330380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330380#issuecomment-2254262585
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If you do not ping listed maintainers for `dooit` package (ie in `Notify maintainers`) they are not going to see this issue.
> 
> Ping: @khaneliman @wesleyjrz
> 
> Log with full chain:
> 
> ```
> error:
>        … while evaluating derivation 'dooit-2.2.0'
>        … while evaluating attribute 'propagatedBuildInputs' of derivation 'dooit-2.2.0'
>        … while evaluating derivation 'python3.12-textual-0.72.0'
>        … while evaluating attribute 'nativeBuildInputs' of derivation 'python3.12-textual-0.72.0'
>        … while evaluating derivation 'python3.12-tree-sitter-languages-1.10.2'
>        … while evaluating attribute 'propagatedBuildInputs' of derivation 'python3.12-tree-sitter-languages-1.10.2'
>        error: tree-sitter0_21-0.21.3 not supported for interpreter python3.12
> ```
> 
> I assume from this fix for `autotools-language-server` (`tree-sitter0_21` was added with it in #316901): #326135 the intended way to fix it is to use `python311` for `dooit` and not fix `tree-sitter0_21` build for python 3.12.
> 
> ```diff
> diff --git a/pkgs/by-name/do/dooit/package.nix b/pkgs/by-name/do/dooit/package.nix
> index ea549fff7196..bdc54b3f5dee 100644
> --- a/pkgs/by-name/do/dooit/package.nix
> +++ b/pkgs/by-name/do/dooit/package.nix
> @@ -1,11 +1,14 @@
>  { lib
>  , fetchFromGitHub
>  , dooit
> -, python3
> +, python311
>  , testers
>  , nix-update-script
>  }:
> 
> +let
> +  python3 = python311;
> +in
>  python3.pkgs.buildPythonApplication rec {
>    pname = "dooit";
>    version = "2.2.0";
> ``

Sorry, I forgot to come back to this... I was trying to see if I could fix textual/tree-sitter-languages/tree-sitter0_21 chain with python312. We can pin to 311 in the meantime.
