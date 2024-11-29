From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: don't preserve ownership information in `defaultUnpack` hook
Date: Fri, 29 Nov 2024 19:55:27 +0000
Message-ID: <359873.rc1863898404@nixpkgs.nixlore.dev>
In-Reply-To: <359873.rc1863195063@nixpkgs.nixlore.dev>
References: <359873@nixpkgs.nixlore.dev> <359873.rc1863195063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359873#discussion_r1863898404
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -1211,7 +1211,7 @@ _defaultUnpack() {
>          # We can't preserve hardlinks because they may have been
>          # introduced by store optimization, which might break things
>          # in the build.
> -        cp -pr --reflink=auto -- "$fn" "$destination"
> +        cp -r --preserve=mode,timestamps --reflink=auto -- "$fn" "$destination"

No, I don't think that's what this does.

From the [GNU coreutils manual section on `cp -p`](https://www.gnu.org/software/coreutils/manual/coreutils.html#index-_002dp-3):

> Using `--preserve` (`-p`) with no attributes listed is equivalent to `--preserve=mode,ownership,timestamps`.

So what this is doing is dropping `cp`'s attempt to copy the ownership information. Note that this would be undone later, since everything in the Nix store is owned by root.
