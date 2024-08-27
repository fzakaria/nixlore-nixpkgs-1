From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildFHSEnvBubblewrap: Fix ignoring
Date: Tue, 27 Aug 2024 07:31:49 +0000
Message-ID: <337591.rc1732296963@nixpkgs.nixlore.dev>
In-Reply-To: <337591.rc1732292441@nixpkgs.nixlore.dev>
References: <337591@nixpkgs.nixlore.dev> <337591.rc1732292441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337591#discussion_r1732296963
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

I think `"''${etc_ignored[@]}" =~ "$i"` a few lines above should be updated as well.
