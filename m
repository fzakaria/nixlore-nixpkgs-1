From: "jonhermansen" <jonhermansen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs_22: 22.16.0 -> 22.17.0
Date: Sat, 05 Jul 2025 17:27:48 +0000
Message-ID: <419727.rc2187502221@nixpkgs.nixlore.dev>
In-Reply-To: <419727.patch.8f7bfa2f6b9a@nixpkgs.nixlore.dev>
References: <419727@nixpkgs.nixlore.dev> <419727.patch.8f7bfa2f6b9a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419727#discussion_r2187502221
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

Should `?full_index=1` always be appended to the URL when pulling patches from GitHub?

I wonder of omitting it can cause issues similar to what @ruuda found in https://github.com/NixOS/nixpkgs/pull/421152#issuecomment-3020344032
