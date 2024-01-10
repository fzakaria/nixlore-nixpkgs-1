From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add kplex v1.4
Date: Wed, 10 Jan 2024 18:54:08 +0000
Message-ID: <280084.rc1447799716@nixpkgs.nixlore.dev>
In-Reply-To: <280084.r1813882316@nixpkgs.nixlore.dev>
References: <280084@nixpkgs.nixlore.dev> <280084.r1813882316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280084#discussion_r1447799716
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/kplex/default.nix b/pkgs/applications/misc/kplex/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +}:
> +stdenv.mkDerivation rec {
> +  pname = "kplex";
> +  version = "1.4";
> +  src = fetchurl {
> +    url = "https://github.com/stripydog/kplex/archive/refs/tags/v${version}.tar.gz";
> +    hash = "sha256-6+PcgQ6QUx3ID6cJNaiNydsdWxqeJZsWpoitT1sJhCw=";
> +  };

```suggestion
  version = "1.4";
  
  src = fetchFromGitHub {
    owner = "stripydog";
    repo = "kplex";
    rev = "v${version}";
    hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
  };
```
we have a nice fetch for github (also for git in general and other things)
