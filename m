From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] gamemode: 1.7 -> 1.8.1
Date: Wed, 27 Dec 2023 13:45:49 +0000
Message-ID: <272943.rc1437052227@nixpkgs.nixlore.dev>
In-Reply-To: <272943.rc1436035626@nixpkgs.nixlore.dev>
References: <272943@nixpkgs.nixlore.dev> <272943.rc1436035626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272943#discussion_r1437052227
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/games/gamemode/default.nix b/pkgs/tools/games/gamemode/default.nix
> @@ -1,45 +1,37 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "FeralInteractive";
> -    repo = pname;
> -    rev = version;
> -    sha256 = "sha256-DIFcmWFkoZOklo1keYcCl6n2GJgzWKC8usHFcJmfarU=";
> +    repo = "gamemode";
> +    rev = "refs/tags/${finalAttrs.version}";

It's mainly just a convention I've been switching to for the packages I maintain:

- `pname` is not always the same as the repo name, so I've been preferring to decouple anything that used to refer to the derivation's `pname` for consistency. I also find it clearer to read that way.
- Some repos have release tags & branches with the same name, and rev doesn't distinguish between the two. I've found it better to be safe and explicitly request a tag to avoid accidentally fetching from a branch.
