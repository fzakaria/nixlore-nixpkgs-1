From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] draupnir: init at 2.0.0
Date: Thu, 04 Jan 2024 02:25:44 +0000
Message-ID: <274052.rc1441206436@nixpkgs.nixlore.dev>
In-Reply-To: <274052.r1803316313@nixpkgs.nixlore.dev>
References: <274052@nixpkgs.nixlore.dev> <274052.r1803316313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274052#discussion_r1441206436
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/draupnir/default.nix b/pkgs/servers/draupnir/default.nix
> @@ -0,0 +1,98 @@
> [...]
> +  packageJSON = ./package.json;
> +
> +  buildPhase = ''
> +      echo "Running preBuild"
> +      runHook preBuild
> +      export HOME=$(mktemp -d)
> +      echo "Building..."
> +      yarn --offline --verbose build

Strictly speaking, this is the only line that builds.

Everything prior to it, should be in `preBuild`.

Copying around files should happen before building, if the build requires it, but likely in `installPhase`, when not.
