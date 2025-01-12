From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mattermost-desktop: 5.9.0 -> 5.10.2; build from source
Date: Sun, 12 Jan 2025 11:17:49 +0000
Message-ID: <370210.rc1912426572@nixpkgs.nixlore.dev>
In-Reply-To: <370210.patch.a95cc2b35bbd@nixpkgs.nixlore.dev>
References: <370210@nixpkgs.nixlore.dev> <370210.patch.a95cc2b35bbd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370210#discussion_r1912426572
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/mattermost-desktop/package.nix b/pkgs/by-name/ma/mattermost-desktop/package.nix
> @@ -1,76 +1,100 @@
> [...]
> -      "aarch64-linux"
> +    changelog = "https://github.com/mattermost/desktop/releases/tag/${src.tag}";
> +    license = lib.licenses.asl20;
> +    platforms = electron.meta.platforms;
> +    maintainers = with lib.maintainers; [
> +      joko
> +      liff
>      ];

There seem to be a few other changes that should be split off into separate commits. I see maintainer and changelog here - those don't seem to be related to "building from source".

You can do this thought experiment: If it turns out that the commit to "build from source" is entirely broken after all and we need to revert it... which changes would you like to still persist?

Both the changes above belong in that category. Maybe some other improvements as well. I see an update script added - cool.

This also helps the reviewer, because consuming those things step-by-step is much easier to do to reason about the changes.
