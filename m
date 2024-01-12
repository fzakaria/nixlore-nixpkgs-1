From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] unstableGitUpdater: Use stableVersion, update to new format, offer hardcoded 0 version
Date: Fri, 12 Jan 2024 20:19:11 +0000
Message-ID: <280501.rc1450890720@nixpkgs.nixlore.dev>
In-Reply-To: <280501.r1818966581@nixpkgs.nixlore.dev>
References: <280501@nixpkgs.nixlore.dev> <280501.r1818966581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280501#discussion_r1450890720
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nix-search-cli/package.nix b/pkgs/by-name/ni/nix-search-cli/package.nix
> @@ -17,7 +17,11 @@ buildGoModule {
> 
>    vendorHash = "sha256-JDOu7YdX9ztMZt0EFAMz++gD7n+Mn1VOe5g6XwrgS5M=";
> 
> -  passthru.updateScript = unstableGitUpdater { };
> +  passthru.updateScript = unstableGitUpdater {
> +    # Almost every commit is tagged as "release-<unix-time>-<commit>", software doesn't keep track of its version
> +    # Using 0 feels closer to what the tagging is trying to express

Similar to `treesheets`, but IMO different because it more or less just expresses the same thing as `unstable-YYYY-MM-DD`. `treesheets` actually uses its weird number internally and presents it to the user in the About dialogue, `nix-search-cli` doesn't seem to use this data.

No strong opinion on this though, I'd leave that up to the maintainer / maybe upstream themselves to decide.
