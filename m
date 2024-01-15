From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curaengine: fix build with GCC 13
Date: Mon, 15 Jan 2024 23:48:37 +0000
Message-ID: <281140.rc1452807590@nixpkgs.nixlore.dev>
In-Reply-To: <281140.patch.37a32b1e5ac0@nixpkgs.nixlore.dev>
References: <281140@nixpkgs.nixlore.dev> <281140.patch.37a32b1e5ac0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281140#discussion_r1452807590
X-GitHub-Login: ghost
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

```suggestion
  # TODO missing import needed for GCC 13 already added upstream, remove in next release
  env.CXXFLAGS = "-include cstdint";
```

env vars are moving under `env`. however, i prefer the upstream patch to including cstdint everywhere.
