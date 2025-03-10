From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xbattbar: fix build with gcc 14, refactor
Date: Mon, 10 Mar 2025 11:57:26 +0000
Message-ID: <388567.rc1987143625@nixpkgs.nixlore.dev>
In-Reply-To: <388567.patch.d1b07b4644c5@nixpkgs.nixlore.dev>
References: <388567@nixpkgs.nixlore.dev> <388567.patch.d1b07b4644c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388567#discussion_r1987143625
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xb/xbattbar/package.nix b/pkgs/by-name/xb/xbattbar/package.nix
> @@ -28,27 +27,36 @@ stdenv.mkDerivation rec {
>    #   does.
>    # - perl shebang patches for acpi/sys scripts
>    # - unhardcode path to checker scripts
> -  patchPhase = ''
> -    patch -p1 < ${./sys-by-default.patch}
> +  # - add missing return type in main function

This comment should be attached to `postPatch`
