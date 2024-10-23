From: "baloo" <baloo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruff-lsp: ruff is now a python package
Date: Wed, 23 Oct 2024 15:42:39 +0000
Message-ID: <350729.rc1813068550@nixpkgs.nixlore.dev>
In-Reply-To: <350729.rc1813059724@nixpkgs.nixlore.dev>
References: <350729@nixpkgs.nixlore.dev> <350729.rc1813059724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350729#discussion_r1813068550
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

Would you mind taking over this PR?
I don't use ruff-lsp myself, and I can't test changes.
