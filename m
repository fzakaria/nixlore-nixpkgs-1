From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] leftwm: fix build, add maintainer
Date: Mon, 02 Sep 2024 14:47:24 +0000
Message-ID: <338992.rc1741021984@nixpkgs.nixlore.dev>
In-Reply-To: <338992.patch.5c75ca50d4d4@nixpkgs.nixlore.dev>
References: <338992@nixpkgs.nixlore.dev> <338992.patch.5c75ca50d4d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338992#discussion_r1741021984
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/leftwm/default.nix b/pkgs/applications/window-managers/leftwm/default.nix
> @@ -20,7 +21,22 @@ rustPlatform.buildRustPackage rec {
> [...]
> +    })
> +  ];
> +
> +  # To show the "correct" git-hash in `leftwm-check` we manually replace the respective string
> +  # can be remove together with the above patch
> +  postPatch = ''
> +    substituteInPlace leftwm/src/bin/leftwm-check.rs \
> +      --replace-fail 'option_env!("GIT_HASH").unwrap_or(git_version::git_version!(fallback = "unknown"))' '"36609e0 patched with `VuiMuich/leftwm: 9358beb`"'

Why not set the environment variable it's explicitly checking for rather than patching?
