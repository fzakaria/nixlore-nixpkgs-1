From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] singularity-tools: miscellaneous fixes (2nd round)
Date: Wed, 14 Aug 2024 19:42:07 +0000
Message-ID: <333843.rc1717466773@nixpkgs.nixlore.dev>
In-Reply-To: <333843.rc1712980044@nixpkgs.nixlore.dev>
References: <333843@nixpkgs.nixlore.dev> <333843.rc1712980044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333843#discussion_r1717466773
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/singularity-tools/default.nix b/pkgs/build-support/singularity-tools/default.nix
> @@ -108,14 +116,14 @@ rec {
> [...]
> -            for c in ${toString contents} ; do
> -              for f in $c/bin/* ; do
> -                if [ ! -e bin/$(basename $f) ] ; then
> -                  ln -s $f bin/
> +            for c in ${lib.escapeShellArgs contents} ; do
> +              for f in "$c"/bin/* ; do
> +                if [ ! -e "bin/$(basename "$f")" ] ; then
> +                  ln -s "$f" bin/

I agree with using `PATH` instead of `/bin` symlinking. I used it in the definition-based build provided by #224636. Here is our previous discussion on this topic: https://github.com/NixOS/nixpkgs/pull/224636/files#r1160279847

> May not be in scope for the PR

I'm unsure if people (we) have reached a consensus about this change, so I didn't include it in this PR.
