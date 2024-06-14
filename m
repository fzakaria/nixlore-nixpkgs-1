From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] binlore: migrate override lore to package passthru
Date: Fri, 14 Jun 2024 19:56:02 +0000
Message-ID: <311811.rc1640281126@nixpkgs.nixlore.dev>
In-Reply-To: <311811.rc1632408531@nixpkgs.nixlore.dev>
References: <311811@nixpkgs.nixlore.dev> <311811.rc1632408531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311811#discussion_r1640281126
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/binlore/default.nix b/pkgs/development/tools/analysis/binlore/default.nix
> @@ -56,58 +56,160 @@ let
> [...]
> +  } (''
> +    execer(){
> +      local verdict="$1"
> +
> +      shift
> +
> +      for path in "$@"; do
> +        if [[ -e "$PWD/$path" ]]; then

Yes and no? :)

I couldn't remember when I was writing it whether the "regular file" bit of `-f` would exclude anything we would actually want to match here. I've had trouble in the past finding a lucid definition of what counts as a regular file and how symlink resolution fits in to the specific context of file property testing (POSIX's own definition strikes me as obtuse). Since this check is mostly just here to make sure we catch typos and removed paths, I decided overmatching was the smaller crime.

I'm happy to change it if you're confident `-f` won't leave out any edge cases we need?
