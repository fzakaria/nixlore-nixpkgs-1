From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.manim: 0.18.1 -> 0.19.0
Date: Tue, 21 Jan 2025 17:05:12 +0000
Message-ID: <375320.rc1924089089@nixpkgs.nixlore.dev>
In-Reply-To: <375320.patch.12c287be6c43@nixpkgs.nixlore.dev>
References: <375320@nixpkgs.nixlore.dev> <375320.patch.12c287be6c43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375320#discussion_r1924089089
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/manim/default.nix b/pkgs/development/python-modules/manim/default.nix
> @@ -175,41 +176,31 @@ in
> [...]
>  
>    postPatch = ''
>      substituteInPlace pyproject.toml \
> -      --replace "--no-cov-on-fail --cov=manim --cov-report xml --cov-report term" ""
> -
> -    substituteInPlace manim/_config/default.cfg \
> -      --replace "ffmpeg_executable = ffmpeg" "ffmpeg_executable = ${lib.getExe ffmpeg}"
> +      --replace-fail "--no-cov-on-fail --cov=manim --cov-report xml --cov-report term" ""

We could now use pytest-cov-stub
