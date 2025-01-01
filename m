From: "majiru" <majiru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rc-9front: introduce package tests & do not assume /usr/bin/env and import from coreutils
Date: Wed, 01 Jan 2025 21:46:55 +0000
Message-ID: <279676.rc1900465434@nixpkgs.nixlore.dev>
In-Reply-To: <279676.rc1521845218@nixpkgs.nixlore.dev>
References: <279676@nixpkgs.nixlore.dev> <279676.rc1521845218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279676#discussion_r1900465434
X-GitHub-Login: majiru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/rc-9front/default.nix b/pkgs/shells/rc-9front/default.nix
> @@ -38,6 +48,19 @@ stdenv.mkDerivation {
>    passthru = {
>      shellPath = "/bin/rc";
>      updateScript = unstableGitUpdater { shallowClone = false; };
> +    tests = {
> +      simple = runCommand "rc-test" { } ''
> +        ${rc-9front}/bin/rc -c 'nl=`{echo} && \
> +          res=`$nl{for(i in `{seq 1 10}) echo $i} && \
> +          echo -n $res' >$out

Sorry to give another poke, but would you be able to give this a look again? I'm still not super sure about the issue you've pointed out here and would like some direction if possible. Thank you!
