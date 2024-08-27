From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildFHSEnvBubblewrap: Fix ignoring
Date: Tue, 27 Aug 2024 07:28:18 +0000
Message-ID: <337591.rc1732292441@nixpkgs.nixlore.dev>
In-Reply-To: <337591.patch.771e3a853c5d@nixpkgs.nixlore.dev>
References: <337591@nixpkgs.nixlore.dev> <337591.patch.771e3a853c5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337591#discussion_r1732292441
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-fhsenv-bubblewrap/default.nix b/pkgs/build-support/build-fhsenv-bubblewrap/default.nix
> @@ -184,7 +184,7 @@ let
>      # loop through all directories in the root
>      for dir in /*; do
>        # if it is a directory and it is not ignored
> -      if [[ -d "$dir" ]] && [[ ! "''${ignored[@]}" =~ "$dir" ]]; then
> +      if [[ -d "$dir" ]] && [[ ! "''${ignored[*]}" =~ " $dir " ]]; then

Wouldn’t this cause the same issue for paths that contain `IFS` (e.g. spaces in this case), as well as ignore first and last elements of the array? [containsElement](https://stackoverflow.com/a/8574392) function seems more reliable, and also a good candidate for inclusion in stdenv.

```console
$ bash -e -u -c 'declare -a ignored=(/foo /bar /baz)
  for dir in "${ignored[@]}"; do
    if [[ ! "${ignored[*]}" =~ " $dir " ]]; then
      echo $dir not ignored, oops
    else
      echo $dir ignored, OK
    fi
  done'
/foo not ignored, oops
/bar ignored, OK
/baz not ignored, oops
```
