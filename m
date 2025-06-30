From: "mksafavi" <mksafavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-fast-build: added bashInteractive as runtime dependency
Date: Mon, 30 Jun 2025 20:01:51 +0000
Message-ID: <420988.rc2175797535@nixpkgs.nixlore.dev>
In-Reply-To: <420988.rc2175738352@nixpkgs.nixlore.dev>
References: <420988@nixpkgs.nixlore.dev> <420988.rc2175738352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420988#discussion_r2175797535
X-GitHub-Login: mksafavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nix-fast-build/package.nix b/pkgs/by-name/ni/nix-fast-build/package.nix
> @@ -22,6 +23,8 @@ python3Packages.buildPythonApplication rec {
>  
>    build-system = [ python3Packages.setuptools ];
>  
> +  propagatedBuildInputs = [ bashInteractive ];
> +
>    makeWrapperArgs = [
>      "--prefix PATH : ${
>        lib.makeBinPath (

Is there any reason for using `makeWrapperArgs` instead of `propagatedBuildInputs`?
When I diffed the warped executable file, I think they're almost the same.
