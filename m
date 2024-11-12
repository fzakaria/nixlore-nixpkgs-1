From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] envision: autopatchelf after build
Date: Tue, 12 Nov 2024 19:53:38 +0000
Message-ID: <337340.rc1838685723@nixpkgs.nixlore.dev>
In-Reply-To: <337340.r2430556613@nixpkgs.nixlore.dev>
References: <337340@nixpkgs.nixlore.dev> <337340.r2430556613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337340#discussion_r1838685723
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/auto-patchelf/source/auto-patchelf.py b/pkgs/by-name/au/auto-patchelf/source/auto-patchelf.py
> @@ -394,14 +413,21 @@ def main() -> None:
>          action="store_true",
>          help="Attempt to search for and relink libc dependencies.",
>      )
> +    parser.add_argument(
> +        "--no-add-existing",

I think the name does not convey the right meaning. I would prefer something like `--no-default-paths` or `--no-self-references`.

The description below can be confusing to the readers too. The thing that is avoided here is adding the paths to patch to the search paths. Ir makes sense as you are supposed to prefer binaries that you are providing over system ones.

That is why I am a bit uncertain about this whole change. Until now this problem has always been solved by removing the libraries that autopatchelf should not consider, or by passing files in paths_to_patch.

The patch is well written, and there is no problem with it _per se_, but I would like to understand why and if it is really needed.
