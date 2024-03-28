From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] FreeBSD: Use separate files for packages
Date: Thu, 28 Mar 2024 13:35:11 +0000
Message-ID: <299347.rc1542993991@nixpkgs.nixlore.dev>
In-Reply-To: <299347.rc1542301223@nixpkgs.nixlore.dev>
References: <299347@nixpkgs.nixlore.dev> <299347.rc1542301223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299347#discussion_r1542993991
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/bsd/freebsd/default.nix b/pkgs/os-specific/bsd/freebsd/default.nix
> @@ -20,885 +17,65 @@ let
> [...]
> -    meta = with lib; {
> -      maintainers = with maintainers; [ ericson2314 ];
> -      platforms = platforms.unix;
> -      license = licenses.bsd2;
> +  f = (self: lib.packagesFromDirectoryRecursive {
> +    callPackage = self.callPackage;
> +    directory = ./by-name;
> +  } // {

OK yeah I didn't even realize the function was unrelated in origin. I'll rename the dir, and then I think we can do the rest as follow-up.
