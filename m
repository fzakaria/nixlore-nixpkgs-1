From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aacgain: Use vendored version of `faad2`
Date: Sun, 17 Dec 2023 18:41:26 +0000
Message-ID: <274745.rc1429239829@nixpkgs.nixlore.dev>
In-Reply-To: <274745.rc1428975955@nixpkgs.nixlore.dev>
References: <274745@nixpkgs.nixlore.dev> <274745.rc1428975955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274745#discussion_r1429239829
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/aacgain/default.nix b/pkgs/applications/audio/aacgain/default.nix
> @@ -1,27 +1,26 @@
> [...]
>      rev = version;
> -    sha256 = "sha256-9Y23Zh7q3oB4ha17Fpm1Hu2+wtQOA1llj6WDUAO2ARU=";
> +    hash = "sha256-842+ueBSrTRs/e14d2LUd+uFi2qgJOYv+dswpC0lgIo=";
>    };
>  
>    postPatch = ''
> -    cp -R ${faad2.src}/* 3rdparty/faad2
> +    rm -rf 3rdparty/mp4v2/*

I'd prefer to switch entirely to the vendored 3rd party libs. Who knows if a future `mp4v2` update won't break it again...
