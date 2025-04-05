From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Colcon
Date: Sat, 05 Apr 2025 19:59:13 +0000
Message-ID: <396406.rc2029958247@nixpkgs.nixlore.dev>
In-Reply-To: <396406.rc2029954739@nixpkgs.nixlore.dev>
References: <396406@nixpkgs.nixlore.dev> <396406.rc2029954739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396406#discussion_r2029958247
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/colcon/default.nix b/pkgs/development/python-modules/colcon/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +}:
> +buildPythonPackage rec {
> +  pname = "colcon-core";
> +  version = "0.19.0";
> +  src = fetchFromGitHub {
> +    owner = "colcon";
> +    repo = "colcon-core";
> +    rev = "f1d3055b2c39abb7b6e272c1cafbaf95780fd9a7";

nixpkgs tries to only package releases, and I don't see why an exception would be made.
After all, that's what the version field on the `buildPythonPackage` function tries to communicate.

If you just point to any commit, nixpkgs' version of a package could have an entirely different feature set than the "real" release of that program / library with said version.

Therefore we want to fetch the repository in the state indicated by the appropriate version tag, and [to quote the docs](https://github.com/NixOS/nixpkgs/blob/master/doc/build-helpers/fetchers.chapter.md#fetchfromgithub-fetchfromgithub)
> If you need to fetch a tag however, you should prefer to use the tag parameter which achieves this in a safer way with less boilerplate.

It also makes a reference to your `sha256` vs. `hash` question:
> Finally, hash corresponds to the hash of the extracted directory. Again, other hash algorithms are also available, but hash is currently preferred.
