From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xmltoman: init at 0.6
Date: Wed, 24 Apr 2024 14:11:53 +0000
Message-ID: <305096.rc1577965703@nixpkgs.nixlore.dev>
In-Reply-To: <305096.rc1577850529@nixpkgs.nixlore.dev>
References: <305096@nixpkgs.nixlore.dev> <305096.rc1577850529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305096#discussion_r1577965703
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xm/xmltoman/package.nix b/pkgs/by-name/xm/xmltoman/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +, stdenv
> +, fetchFromGitHub
> +, perl538Packages
> +, perl
> +, installShellFiles
> +}:
> +
> +stdenv.mkDerivation rec {

> the `installPhase` calls the Makefile and the makefile results in error due to this [configuration lines](https://github.com/atsb/xmltoman/blob/master/Makefile?rgh-link-date=2024-04-24T14%3A01%3A47Z#L7-15). The `buildPhase` contains the needed argument for the makefile.

Have you tried that? If you define `installPhase` yourself, the makefile should not be executed, and you can use `dontBuild`instead.
