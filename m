From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnumake: do not use MAKE_CXX
Date: Mon, 19 Aug 2024 00:19:14 +0000
Message-ID: <314716.rc1721097228@nixpkgs.nixlore.dev>
In-Reply-To: <314716.patch.5fec23489572@nixpkgs.nixlore.dev>
References: <314716@nixpkgs.nixlore.dev> <314716.patch.5fec23489572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314716#discussion_r1721097228
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/gnumake/default.nix b/pkgs/development/tools/build-managers/gnumake/default.nix
> @@ -22,17 +22,20 @@ stdenv.mkDerivation rec {
> [...]
> +  #  $ git am --directory=../patches
> +  #  $ # make changes, resolve conflicts, etc.
> +  #  $ git format-patch --output-directory ../patches --diff-algorithm=histogram $version
> +  #
> +  # TODO: stdenv’s setup.sh should be aware of patch directories. It’s very
> +  # convenient to keep them in a separate directory but we can defer listing the
> +  # directory until derivation realization to avoid unnecessary Nix evaluations.
> +  patches = lib.filesystem.listFilesRecursive ./patches;

As I wrote on #335579, I sort of love the old approach where the patches are just listed out. I'm willing to hear the case, but my "do the most simple thing" [grugbrain](https://grugbrain.dev/) triggers when there's magical patch application.

I'm willing to experiment, though.
