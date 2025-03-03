From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xrsh: init at 0.143
Date: Mon, 03 Mar 2025 11:11:49 +0000
Message-ID: <375328.rc1977326975@nixpkgs.nixlore.dev>
In-Reply-To: <375328.rc1975246741@nixpkgs.nixlore.dev>
References: <375328@nixpkgs.nixlore.dev> <375328.rc1975246741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375328#discussion_r1977326975
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xr/xrsh/package.nix b/pkgs/by-name/xr/xrsh/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +  src = fetchFromGitea {
> +    fetchSubmodules = true;
> +    domain = "codeberg.org";
> +    owner = "xrsh";
> +    repo = "xrsh";
> +    url = "https://codeberg.org/xrsh/xrsh.git";
> +    rev = "435ac2fc51d5966a86607bb5ede3661a210157d4";
> +    hash = "sha256-g+YxeExomlWHF7suzlPjUlZe6eXa9MPA10bCoifQO1I=";

@coderofsalvation 2 Options here for you:

1. Use the `updateScript` so Nixpkgs automation can bump the package for you. This will either require you to accept that the version of the package will be `0-unstable-YYYY-MM-DD`, or require you to properly tag your versions in your repository so the automation will use the correct version numbers. If you do add tags, then you can also use the `gitUpdater` instead so only stable versions get bumped to.
2. Leave the updating completely up to you.

Up to you which one you want to go with (though my opinion is that an `updateScript` would be the way to go).
