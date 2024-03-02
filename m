From: "szlend" <szlend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/pingvin-share: init at 0.29.0
Date: Sat, 02 Mar 2024 00:24:48 +0000
Message-ID: <287565.rc1509746245@nixpkgs.nixlore.dev>
In-Reply-To: <287565.rc1501866599@nixpkgs.nixlore.dev>
References: <287565@nixpkgs.nixlore.dev> <287565.rc1501866599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287565#discussion_r1509746245
X-GitHub-Login: szlend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/pingvin-share/backend.nix b/pkgs/servers/pingvin-share/backend.nix
> @@ -0,0 +1,50 @@
> [...]
> +buildNpmPackage {
> +  pname = "pingvin-share-backend";
> +  inherit version;
> +
> +  src = "${src}/backend";
> +
> +  postPatch = ''
> +    cp ${./backend-package-lock.json} package-lock.json

Hm, is this still an issue? I can't reproduce this on `aarch64-darwin`/`aarch64-linux` with:

```nix
# backend
npmDepsHash = "sha256-rXksLrT/WCy7ESEBNeKes+CxBdjmV6uZO24Rkf1urbk=";

# frontend
npmDepsHash = "sha256-C0YKbiZzdj8HIGM3ivQ9+KhGsC5IfVz54ZhKZmlXcoA=";
```

I've also seen some packages run `npm-lockfile-fix` in `postFetch` of `fetchFromGitHub` if that's still an issue.

Edit: Maybe that doesn't make sense though if the point is to add hashes to npm deps for reproducibility.
