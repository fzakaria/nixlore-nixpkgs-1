From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/modules: improve error message when option is being accessed that isn't defined
Date: Fri, 30 Aug 2024 09:43:29 +0000
Message-ID: <338362.rc1738322502@nixpkgs.nixlore.dev>
In-Reply-To: <338362.patch.ab8bf8c35beb@nixpkgs.nixlore.dev>
References: <338362@nixpkgs.nixlore.dev> <338362.patch.ab8bf8c35beb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338362#discussion_r1738322502
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -861,7 +861,7 @@ let
>        else
>          # (nixos-option detects this specific error message and gives it special
>          # handling.  If changed here, please change it there too.)
> -        throw "The option `${showOption loc}' is used but not defined.";
> +        throw "The option `${showOption loc}' is being accessed but has no value defined. Try setting the option.";

```suggestion
        throw "The option `${showOption loc}' was accessed but has no value defined. Try setting the option.";
```
