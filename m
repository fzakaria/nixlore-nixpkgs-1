From: "PatrickDaG" <PatrickDaG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/your_spotify: init at 1.10.1
Date: Thu, 07 Mar 2024 17:21:09 +0000
Message-ID: <293817.rc1516546338@nixpkgs.nixlore.dev>
In-Reply-To: <293817.rc1514930008@nixpkgs.nixlore.dev>
References: <293817@nixpkgs.nixlore.dev> <293817.rc1514930008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293817#discussion_r1516546338
X-GitHub-Login: PatrickDaG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yo/your_spotify/client.nix b/pkgs/by-name/yo/your_spotify/client.nix
> @@ -0,0 +1,54 @@
> [...]
> +  prefetch-yarn-deps,
> +  src,
> +  version,
> +  yarn,
> +}:
> +mkYarnPackage rec {
> +  inherit version src;
> +  name = "your_spotify_client-${version}";

The problem it that `mkYarnPackage` takes the name from the package.json located in the source folder. Due to the repository layout using npms workspaces this name is `your_spotify/root` which results in the package name generated being `your_spotify-root-1.8.0`. I wanted to avoid the root infix and thus set the name directly. But if the infix is less undesirable than using `name` directly I can change it of course.
