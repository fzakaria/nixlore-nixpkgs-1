From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] nixos-rebuild-ng: add module changes and port tests from nixos-rebuild
Date: Tue, 10 Dec 2024 13:59:01 +0000
Message-ID: <363922.rc1878147653@nixpkgs.nixlore.dev>
In-Reply-To: <363922.rc1878139842@nixpkgs.nixlore.dev>
References: <363922@nixpkgs.nixlore.dev> <363922.rc1878139842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363922#discussion_r1878147653
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/package.nix b/pkgs/by-name/ni/nixos-rebuild-ng/package.nix
> @@ -69,6 +77,10 @@ python3Packages.buildPythonApplication rec {
>  
>    pytestFlagsArray = [ "-vv" ];
>  
> +  makeWrapperArgs = lib.optionals (withTmpdir != null) [
> +    "--set TMPDIR ${withTmpdir}"

Sadly it can't be `--set-default` because `TMPDIR` is set by default in macOS:
```
$ echo $TMPDIR
/var/folders/cn/<random>/T/
```
If you have any other suggestions on how to fix this issue, I am all ears.
