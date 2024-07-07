From: "Wulfsta" <Wulfsta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libfive: 0-unstable-2024-03-28 -> 0-unstable-2024-06-23
Date: Sun, 07 Jul 2024 16:08:01 +0000
Message-ID: <324700.rc1667722366@nixpkgs.nixlore.dev>
In-Reply-To: <324700.rc1667708797@nixpkgs.nixlore.dev>
References: <324700@nixpkgs.nixlore.dev> <324700.rc1667708797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324700#discussion_r1667722366
X-GitHub-Login: Wulfsta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libfive/default.nix b/pkgs/development/libraries/libfive/default.nix
> @@ -96,7 +96,9 @@ stdenv.mkDerivation {
>      "libfive.stdlib"
>    ];
>  
> -  passthru.updateScript = unstableGitUpdater { };
> +  passthru.updateScript = unstableGitUpdater {
> +    tagFormat = "";
> +  };

@pbsds the default is `”*”`, which for some reason causes the script to pick up a tag from 2017 and attempt to parse it, which fails because the tag format is not numeric. I don’t know why this wasn’t encountered previously, I didn’t bother looking to see if there was a change in the updater script.
