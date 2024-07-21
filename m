From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] draupnir: init at 2.0.0
Date: Sun, 21 Jul 2024 16:12:34 +0000
Message-ID: <274052.rc1685771124@nixpkgs.nixlore.dev>
In-Reply-To: <274052.r2190360539@nixpkgs.nixlore.dev>
References: <274052@nixpkgs.nixlore.dev> <274052.r2190360539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274052#discussion_r1685771124
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dr/draupnir/package.nix b/pkgs/by-name/dr/draupnir/package.nix
> @@ -0,0 +1,97 @@
> [...]
> +
> +    buildPhase = ''
> +      echo "Running preBuild"
> +      runHook preBuild
> +      echo "Building..."
> +      yarn --offline --verbose build
> +      echo "Running postBuild..."
> +      runHook postBuild

Calling hooks triggers a log entry when they exist for a while now, so the prints are probably redundant.

```
draupnir> Running phase: buildPhase
draupnir> Running preBuild
draupnir> evaling implicit 'preBuild' string hook
draupnir> Copying built matrix-sdk-crypto-nodejs modules to package...
draupnir> Adding version.txt...
draupnir> Building...
yarn run v1.22.22
[...]]
Done in 19.14s.
draupnir> Running postBuild...
