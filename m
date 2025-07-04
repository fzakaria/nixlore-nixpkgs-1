From: "starius" <starius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lightning-terminal: fixed building frontend and embedding it into backend
Date: Fri, 04 Jul 2025 04:24:45 +0000
Message-ID: <418337.rc2184308737@nixpkgs.nixlore.dev>
In-Reply-To: <418337.rc2183984738@nixpkgs.nixlore.dev>
References: <418337@nixpkgs.nixlore.dev> <418337.rc2183984738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418337#discussion_r2184308737
X-GitHub-Login: starius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/lightning-terminal/package.nix b/pkgs/by-name/li/lightning-terminal/package.nix
> @@ -30,6 +35,18 @@ buildGoModule rec {
> [...]
> +    echo "Copying app build output into app/build dir to embed into litd."
> +    cp -r ${lightning-app}/* source/app/build/
> +
> +    echo "Asserting that app/build/index.html exists."
> +    if [ ! -f source/app/build/index.html ]; then
> +      echo "ERROR: app/build/index.html not found!"
> +      exit 1
> +    fi

I decided to keep this check. It is fast and helps failing fast during the build, not at test phase. I added your HTTP test as well, thank you!
