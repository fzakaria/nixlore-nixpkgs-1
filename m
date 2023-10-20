From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc/stdenv: rewrite manual build procedure to be closer to an auto-build
Date: Fri, 20 Oct 2023 01:16:22 +0000
Message-ID: <262137.rc1366323123@nixpkgs.nixlore.dev>
In-Reply-To: <262137.patch.8f9e7321f312@nixpkgs.nixlore.dev>
References: <262137@nixpkgs.nixlore.dev> <262137.patch.8f9e7321f312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262137#discussion_r1366323123
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/stdenv.chapter.md b/doc/stdenv/stdenv.chapter.md
> @@ -101,25 +101,48 @@ genericBuild
> [...]
>  nix-shell '<nixpkgs>' -A some_package
> -eval "${unpackPhase:-unpackPhase}"
> -cd $sourceRoot
> -eval "${patchPhase:-patchPhase}"
> -eval "${configurePhase:-configurePhase}"
> -eval "${buildPhase:-buildPhase}"
> +# Or, equivalently, using the experimental nix-command feature:
> +SHELL=bash nix --extra-experimental-features nix-command develop -f '<nixpkgs>' some_package

Since this is very likely to be encountered by beginners early on, let's not confuse them with multiple options they won't be able to judge at this point.

```suggestion
```
