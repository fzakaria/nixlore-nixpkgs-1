From: "kalekseev" <kalekseev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruff-lsp: ruff is now a python package
Date: Wed, 23 Oct 2024 15:38:16 +0000
Message-ID: <350729.rc1813059724@nixpkgs.nixlore.dev>
In-Reply-To: <350729.patch.30332725db60@nixpkgs.nixlore.dev>
References: <350729@nixpkgs.nixlore.dev> <350729.patch.30332725db60@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350729#discussion_r1813059724
X-GitHub-Login: kalekseev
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

I think the wrapper can be removed in this setup, at least in the past ruff-lsp had code that were searching for ruff in adjacent ruff python package, the wrapper was needed because we didn't have this package installed.
