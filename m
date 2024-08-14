From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] singularity-tools: miscellaneous fixes (2nd round)
Date: Wed, 14 Aug 2024 20:22:27 +0000
Message-ID: <333843.rc1717506179@nixpkgs.nixlore.dev>
In-Reply-To: <333843.rc1712980479@nixpkgs.nixlore.dev>
References: <333843@nixpkgs.nixlore.dev> <333843.rc1712980479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333843#discussion_r1717506179
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/singularity-tools/default.nix b/pkgs/build-support/singularity-tools/default.nix
> @@ -108,14 +116,14 @@ rec {
> [...]
> +              cp -r "$f" "./$f"
> +            done < "$layerClosure"
> 
> -            for c in ${toString contents} ; do
> -              for f in $c/bin/* ; do
> -                if [ ! -e bin/$(basename $f) ] ; then
> -                  ln -s $f bin/
> +            for c in ${lib.escapeShellArgs contents} ; do

I agree that storing a long list of items in a variable and passing it to the Bash string is more elegant than dumping a long line into it. Unfortunately, `vmTools.runInLinuxVM` currently fails when the input derivation has `__structuredAttrs = true` (#334705).

Even though `contents` would most likely be out paths of packages, which are unlikely to contain spaces, I still hope to prevent unexpected splits of a space-containing path. Passing an attribute that concatenates `contents` with `\n` or `\0` just to read from it might confuse future developers.

(Thank you for helping find the `vmTools`-and-`__structuredAttrs` issue. Now I know why my locally-revised version of #268199 fails.)
