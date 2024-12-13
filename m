From: "antoineco" <antoineco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] awsume: install correct Zsh autocompletion
Date: Fri, 13 Dec 2024 18:38:43 +0000
Message-ID: <364989.rc1884338696@nixpkgs.nixlore.dev>
In-Reply-To: <364989.patch.4f06df4e3c16@nixpkgs.nixlore.dev>
References: <364989@nixpkgs.nixlore.dev> <364989.patch.4f06df4e3c16@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364989#discussion_r1884338696
X-GitHub-Login: antoineco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/awsume/default.nix b/pkgs/tools/admin/awsume/default.nix
> @@ -42,7 +42,7 @@ buildPythonApplication rec {
>    postInstall = ''
>      installShellCompletion --cmd awsume \
>        --bash <(PYTHONPATH=./awsume/configure ${python3}/bin/python3 -c"import autocomplete; print(autocomplete.SCRIPTS['bash'])") \
> -      --zsh <(PYTHONPATH=./awsume/configure ${python3}/bin/python3 -c"import autocomplete; print(autocomplete.SCRIPTS['zsh'])") \
> +      --zsh <(PYTHONPATH=./awsume/configure ${python3}/bin/python3 -c"import autocomplete; print(autocomplete.ZSH_AUTOCOMPLETE_FUNCTION)") \

I was just thinking, since this command outputs a string like:
```
#compdef awsume
_arguments "*: :($(awsume-autocomplete))"
```
maybe we could go one step further and substitute the `awsume-autocomplete` command with its full Nix store path `$out/bin/awsume-autocomplete`?
I'm relatively new to this so any assistance is welcome.
