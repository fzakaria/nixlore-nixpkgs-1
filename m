From: "jackyliu16" <jackyliu16@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mingtest: init at 0.1.9
Date: Thu, 18 Jul 2024 08:13:38 +0000
Message-ID: <327902.rc1682408440@nixpkgs.nixlore.dev>
In-Reply-To: <327902.patch.33bcb49957ec@nixpkgs.nixlore.dev>
References: <327902@nixpkgs.nixlore.dev> <327902.patch.33bcb49957ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327902#discussion_r1682408440
X-GitHub-Login: jackyliu16
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/mingtest/package.nix b/pkgs/by-name/mi/mingtest/package.nix
> @@ -0,0 +1,25 @@
> [...]
> +
> +  stdenv.mkDerivation {
> +     name = "mingtest";
> +     version = "0.1.9-1";
> +     src = fetchGit {
> +        url = "https://github.com/craflin/mingtest.git";
> +        ref = "master";
> +  };

**correction:** You should use other fetch method, for example [fetchFromGitHub](https://nixos.org/manual/nixpkgs/stable/#fetchfromgithub).

It seems nixpkgs has restricted to use fetchGit.
----
ERROR:
<del>You are init this package in specify version, thus you have to
use something like follows OR just change to fetchFromGitHub to use it's version param.</del>
```
builtins.fetchGit {
  url = "https://github.com/craflin/mingtest.gi";
  ref = "refs/tags/0.1.9-1";
}
```
https://discourse.nixos.org/t/rev-and-ref-attributes-in-builtins-fetchgit-and-maybe-flakes-too/20588/6
