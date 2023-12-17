From: "mfrischknecht" <mfrischknecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aacgain: Use vendored version of `faad2`
Date: Sun, 17 Dec 2023 02:09:44 +0000
Message-ID: <274745.rc1428987731@nixpkgs.nixlore.dev>
In-Reply-To: <274745.rc1428975955@nixpkgs.nixlore.dev>
References: <274745@nixpkgs.nixlore.dev> <274745.rc1428975955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274745#discussion_r1428987731
X-GitHub-Login: mfrischknecht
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

Yes, from a "I want to get this package working" perspective, I don't really see any good approaches here. What came to my mind:

- This hybrid approach here
- Use the nixpkgs version of `faad2`, and downgrade it through overrides (to me, this sound like the same thing, but way more complicated)
- Switch entirely to the vendored 3rd party libs, as that's what the upstream project is effectively built against
- Somehow patch the CMake setup to work properly with the current nixpkgs version of faad2 (complicated, and frankly wrestling with CMake is beyond my pain tolerance threshold)
