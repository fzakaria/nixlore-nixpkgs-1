From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnumake: do not use MAKE_CXX
Date: Sun, 18 Aug 2024 11:00:45 +0000
Message-ID: <314716.rc1720950332@nixpkgs.nixlore.dev>
In-Reply-To: <314716.patch.5fec23489572@nixpkgs.nixlore.dev>
References: <314716@nixpkgs.nixlore.dev> <314716.patch.5fec23489572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314716#discussion_r1720950332
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/gnumake/default.nix b/pkgs/development/tools/build-managers/gnumake/default.nix
> @@ -22,17 +22,20 @@ stdenv.mkDerivation rec {
> [...]
> +  #  $ cd make && git checkout -b nixpkgs $version
> +  #  $ git am --directory=../patches
> +  #  $ # make changes, resolve conflicts, etc.
> +  #  $ git format-patch --output-directory ../patches --diff-algorithm=histogram $version
> +  #
> +  # TODO: stdenv’s setup.sh should be aware of patch directories. It’s very
> +  # convenient to keep them in a separate directory but we can defer listing the
> +  # directory until derivation realization to avoid unnecessary Nix evaluations.

Created #335579
