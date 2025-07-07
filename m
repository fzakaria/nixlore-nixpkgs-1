From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] malloc improvements
Date: Mon, 07 Jul 2025 05:55:25 +0000
Message-ID: <423081.rc2189038375@nixpkgs.nixlore.dev>
In-Reply-To: <423081.patch.276a67c5de31@nixpkgs.nixlore.dev>
References: <423081@nixpkgs.nixlore.dev> <423081.patch.276a67c5de31@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423081#discussion_r2189038375
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rp/rpmalloc/package.nix b/pkgs/by-name/rp/rpmalloc/package.nix
> @@ -0,0 +1,75 @@
> [...]
> +  ninja,
> +  python3,
> +  fetchFromGitHub,
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "rpmalloc";
> +  version = "unstable-2025-05-26";

```suggestion
  version = "1.4.5-unstable-2025-05-26";
```
1. Unstable commits should still be prefixed by a numeric version, either taken from the source or, if there's none, a zero
2. This repo contains tags, so you must include the latest tag in the version string

(also, why not package from the tag itself? are there important commits afterwards?)
