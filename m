From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchFromGitHub: use passthru instead of // to expose rev and friends; fetchgit: support adding extra passthru values
Date: Fri, 03 Jan 2025 01:54:52 +0000
Message-ID: <370432.rc1901415218@nixpkgs.nixlore.dev>
In-Reply-To: <370432.rc1901408484@nixpkgs.nixlore.dev>
References: <370432@nixpkgs.nixlore.dev> <370432.rc1901408484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370432#discussion_r1901415218
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchgit/default.nix b/pkgs/build-support/fetchgit/default.nix
> @@ -121,6 +122,6 @@ stdenvNoCC.mkDerivation {
>    passthru = {
>      gitRepoUrl = url;
>      inherit tag;
> -  };
> +  } // passthru;

Yes, I also don't like NOOP. Maybe I'm trying to construct a static language out of a dynamic one, but I _do_ like this:

https://github.com/NixOS/nixpkgs/blob/5e4cd3d97a82472de5c8a1ba572b6777f824da65/pkgs/build-support/replace-vars/replace-vars-with.nix#L75-L79

The idea being that the parameter is there to _supplement_ the set of values in passthru but not _override_ values which are expected to have a definite meaning computed in the function.
