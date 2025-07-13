From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] argo-workflows: remove unused staticfiles
Date: Sun, 13 Jul 2025 13:48:01 +0000
Message-ID: <423982.rc2203397409@nixpkgs.nixlore.dev>
In-Reply-To: <423982.rc2203374921@nixpkgs.nixlore.dev>
References: <423982@nixpkgs.nixlore.dev> <423982.rc2203374921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423982#discussion_r2203397409
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/argo-workflows/package.nix b/pkgs/by-name/ar/argo-workflows/package.nix
> @@ -62,8 +33,6 @@ buildGoModule rec {
>    preBuild = ''
>      mkdir -p ui/dist/app
>      echo "Built without static files" > ui/dist/app/index.html

The link you posted is part of the `ui` package, which is **not** built, according to the now removed comment above the static files derivation.

I just tried: Removing the `preBuild` phase entirely builds just fine. And it doesn't matter whether it's there or not, the store path doesn't contain the dist folder anyway. So there is literally no point in keeping it.
