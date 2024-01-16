From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curaengine: fix build with GCC 13
Date: Tue, 16 Jan 2024 09:44:50 +0000
Message-ID: <281140.rc1453173656@nixpkgs.nixlore.dev>
In-Reply-To: <281140.rc1453145600@nixpkgs.nixlore.dev>
References: <281140@nixpkgs.nixlore.dev> <281140.rc1453145600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281140#discussion_r1453173656
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/curaengine/default.nix b/pkgs/applications/misc/curaengine/default.nix
> @@ -16,6 +16,9 @@ stdenv.mkDerivation rec {
>  
>    cmakeFlags = [ "-DCURA_ENGINE_VERSION=${version}" ];
>  
> +  # TODO already fixed in master, remove in next release
> +  patches = [ ./missing-import-cstdint-when-gcc-13.diff ];
> +

Oh you can add `includes`, didn't know. I didn't want to use the entire commit as patch because it also does other things.
Done, thanks!
