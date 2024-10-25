From: "baloo" <baloo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruff-lsp: ruff is now a python package
Date: Fri, 25 Oct 2024 16:26:03 +0000
Message-ID: <350729.rc1817004439@nixpkgs.nixlore.dev>
In-Reply-To: <350729.rc1813059724@nixpkgs.nixlore.dev>
References: <350729@nixpkgs.nixlore.dev> <350729.rc1813059724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350729#discussion_r1817004439
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/ruff-lsp/package.nix b/pkgs/by-name/ru/ruff-lsp/package.nix
> @@ -50,7 +42,7 @@ python3Packages.buildPythonApplication rec {
>  
>    makeWrapperArgs = [
>      # prefer ruff from user's PATH, that's usually desired behavior
> -    "--suffix PATH : ${lib.makeBinPath [ ruff ]}"
> +    "--suffix PATH : ${lib.makeBinPath (with python3Packages; [ ruff ])}"

So this can't be removed because ruff-lsp doesn't use the python library to lookup the path to ruff.
