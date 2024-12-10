From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] nixos-rebuild-ng: add module changes and port tests from nixos-rebuild
Date: Tue, 10 Dec 2024 14:03:56 +0000
Message-ID: <363922.rc1878156537@nixpkgs.nixlore.dev>
In-Reply-To: <363922.rc1878139842@nixpkgs.nixlore.dev>
References: <363922@nixpkgs.nixlore.dev> <363922.rc1878139842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363922#discussion_r1878156537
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

By the way:

- macOS users can still override this change with `nixos-rebuild-ng.override { withTmpdir = "/something"; }`
- The only usage of `TMPDIR` is for SSH Control Pane, that should be a socket file (so it should be a small file)
