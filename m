From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] aseprite: 1.3.6 -> 1.3.7
Date: Fri, 14 Jun 2024 22:46:23 +0000
Message-ID: <317258.rc1640418038@nixpkgs.nixlore.dev>
In-Reply-To: <317258.patch.e329e660bb11@nixpkgs.nixlore.dev>
References: <317258@nixpkgs.nixlore.dev> <317258.patch.e329e660bb11@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317258#discussion_r1640418038
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sk/skia-aseprite/update.sh b/pkgs/by-name/sk/skia-aseprite/update.sh
> @@ -0,0 +1,60 @@
> [...]
> +    printf >&2 -- '----------\n\n'
> +  done < <(grep -E -- "$depfilter" <<< "$third_party_deps")
> +  printf '}\n'
> +}
> +
> +update_version() {
> +  local newver newrev
> +  newver=$(curl -fsSL -H 'Accept: application/vnd.github+json' https://api.github.com/repos/aseprite/skia/releases/latest \

GitHub API has requests limits, it's good practice to include GITHUB_TOKEN to avoid issues.
(The issue I refer is, the bot runs this kind of script for thousands of packages, so that rate limit can reach sooner than usual, then, it is going to take longer for the script to succeed, it would succeed when it is executed earlier rather than later.)

One example, from another package:

https://github.com/NixOS/nixpkgs/blob/5e9fc51b5be0f0c11cab93f69765f8e6a5e011fc/pkgs/by-name/fl/fluxcd/update.sh#L10
