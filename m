From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curaengine: fix build with GCC 13
Date: Tue, 16 Jan 2024 09:03:32 +0000
Message-ID: <281140.rc1453119297@nixpkgs.nixlore.dev>
In-Reply-To: <281140.rc1452807590@nixpkgs.nixlore.dev>
References: <281140@nixpkgs.nixlore.dev> <281140.rc1452807590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281140#discussion_r1453119297
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/curaengine/default.nix b/pkgs/applications/misc/curaengine/default.nix
> @@ -16,6 +16,11 @@ stdenv.mkDerivation rec {
>  
>    cmakeFlags = [ "-DCURA_ENGINE_VERSION=${version}" ];
>  
> +  CXXFLAGS = [
> +    # TODO missing import needed for GCC 13 already added upstream, remove in next release
> +    "-include cstdint"
> +  ];
> +

Didn't know about `env`, thanks!
I reverted the branch to the previous commit, I also was torn between having a patch (more difficult to maintain) or import that library everywhere (easier to maintain but uglier). But better thinking about it in this case the import problem is already fixed in `master` upstream, so the first solution is not less maintainable.
