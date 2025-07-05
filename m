From: "jonhermansen" <jonhermansen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs_22: 22.16.0 -> 22.17.0
Date: Sat, 05 Jul 2025 19:04:35 +0000
Message-ID: <419727.rc2187627860@nixpkgs.nixlore.dev>
In-Reply-To: <419727.rc2187502221@nixpkgs.nixlore.dev>
References: <419727@nixpkgs.nixlore.dev> <419727.rc2187502221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419727#discussion_r2187627860
X-GitHub-Login: jonhermansen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/nodejs/v22.nix b/pkgs/development/web/nodejs/v22.nix
> @@ -52,11 +52,11 @@ buildNodejs {
> [...]
> -      # Can be removed after https://github.com/NixOS/nixpkgs/pull/403958.
> +      # Fix for flaky test
> +      # TODO: remove when included in a release
>        (fetchpatch2 {
> -        url = "https://github.com/nodejs/node/commit/9aa57bf8dab2dbfb8b6974fe71d5dbe6daf66244.patch?full_index=1";
> -        hash = "sha256-k3h8mPgvaIYGAkGmaL+ix7kUnyLw4/PF7wXMAWrPMXo=";
> -        revert = true;
> +        url = "https://github.com/nodejs/node/commit/cd685fe3b6b18d2a1433f2635470513896faebe6.patch?full_index=1";

https://stackoverflow.com/a/18134919

> This question is actually answered in [Chapter 7 of the Pro Git book](http://git-scm.com/book/en/v2/Git-Tools-Revision-Selection#Short-SHA-1):
>
>> Generally, eight to ten characters are more than enough to be unique within a project. For example, as of February 2019, the Linux kernel (which is a fairly sizable project) has over 875,000 commits and almost seven million objects in its object database, with no two objects whose SHA-1s are identical in the first 12 characters.

The short indices in the diff above are 14 characters long.
