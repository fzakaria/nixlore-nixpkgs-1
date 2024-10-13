From: "zimward" <zimward@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] git-blame-someone-else: init at 0-unstable-2018-06-13
Date: Sun, 13 Oct 2024 03:36:04 +0000
Message-ID: <348184.rc1797989028@nixpkgs.nixlore.dev>
In-Reply-To: <348184.patch.c5081831ec63@nixpkgs.nixlore.dev>
References: <348184@nixpkgs.nixlore.dev> <348184.patch.c5081831ec63@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348184#discussion_r1797989028
X-GitHub-Login: zimward
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git-blame-someone-else/package.nix b/pkgs/by-name/gi/git-blame-someone-else/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "git-blame-someone-else";
> +  version = "0";
> +
> +  src = fetchurl {
> +    url = "https://github.com/jayphelps/git-blame-someone-else/archive/refs/heads/master.zip";
> +    hash = "sha256-jZkUKv2SV28wsM18tCqNxoCZmLxdYH2Idh9RLibH2yA=";
> +  };

```suggestion
  fetchFromGitHub,
}:

stdenv.mkDerivation (finalAttrs: {
  pname = "git-blame-someone-else";
  version = "0";

  src = fetchFromGitHub {
    owner = "jayphelps";
    repo="git-blame-someone-else";
    rev="master";
    hash = "sha256-jZkUKv2SV28wsM18tCqNxoCZmLxdYH2Idh9RLibH2yA=";
  };
```
using the appropriate git fetcher is always preferable.
