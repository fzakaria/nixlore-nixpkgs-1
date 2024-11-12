From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] envision: autopatchelf after build
Date: Tue, 12 Nov 2024 21:20:57 +0000
Message-ID: <337340.rc1838787863@nixpkgs.nixlore.dev>
In-Reply-To: <337340.rc1838685723@nixpkgs.nixlore.dev>
References: <337340@nixpkgs.nixlore.dev> <337340.rc1838685723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337340#discussion_r1838787863
X-GitHub-Login: Pandapip1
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

> The patch is well written, and there is no problem with it *per se*, but I would like to understand why and if it is really needed.

The reason this is needed is that in an fhsenv (such as the envision build environment), auto-patchelf will find the libraries in the fhsenv due to the binaries' rpaths, and won't modify the binaries that need the rpaths to point into the nix store.

> I would prefer something like `--no-default-paths` or `--no-self-references`.

I disagree. `--no-default-paths` implies that there are "default paths" that this option disables. That would be incorrect. `--no-self-references` is also wrong, it's the RPATHs of the existing binaries that are automatically added, not the binaries themselves.
