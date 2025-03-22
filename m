From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] projectm-sdl-cpp: mark as not compiling on darwin
Date: Sat, 22 Mar 2025 20:58:23 +0000
Message-ID: <392047.rc2008914154@nixpkgs.nixlore.dev>
In-Reply-To: <392047.patch.cccee697a5c9@nixpkgs.nixlore.dev>
References: <392047@nixpkgs.nixlore.dev> <392047.patch.cccee697a5c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392047#discussion_r2008914154
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/projectm-sdl-cpp/package.nix b/pkgs/by-name/pr/projectm-sdl-cpp/package.nix
> @@ -60,5 +60,6 @@ stdenv.mkDerivation {
>      maintainers = with lib.maintainers; [ fgaz ];
>      mainProgram = "projectMSDL";
>      platforms = lib.platforms.all;
> +    badPlatforms = lib.platforms.darwin;

There is some nuance in how to mark a package as not buildable (see [the docs](https://nixos.org/manual/nixpkgs/unstable/#sec-standard-meta-attributes)). You can

* Remove the platform from `platforms` is the package is not supported on that platform (usually determined by upstream)
* Add the platform to `badPlatforms` if the package is inherently not buildable on that platform (for example a package that requires dynamic linking would have static platforms in this field)
* Set `broken` to `true` if we could build it but we don't yet (ie. it's our bug and ideally it should be fixed). However, if the package is a library we have to consider that this affects the ability to optionally depend on it (see the docs for `broken`)
* ...probably others that I forgot

And of course the lines are often blurred. In this case I'd use `broken` since it looks like [the project is supposed to work on darwin too](https://github.com/projectM-visualizer/frontend-sdl-cpp?tab=readme-ov-file#macos)
