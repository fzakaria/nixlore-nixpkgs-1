From: "DaVinci42" <DaVinci42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ffsubsync: remove future dependency
Date: Mon, 23 Jun 2025 03:40:05 +0000
Message-ID: <418968.rc2160658898@nixpkgs.nixlore.dev>
In-Reply-To: <418968.rc2160413312@nixpkgs.nixlore.dev>
References: <418968@nixpkgs.nixlore.dev> <418968.rc2160413312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418968#discussion_r2160658898
X-GitHub-Login: DaVinci42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ff/ffsubsync/package.nix b/pkgs/by-name/ff/ffsubsync/package.nix
> @@ -23,7 +23,6 @@ python3.pkgs.buildPythonApplication rec {
>      charset-normalizer
>      faust-cchardet
>      ffmpeg-python
> -    future
>      numpy
>      pkgs.ffmpeg

If you're referring to pkgs.ffmpeg here - while it's not a build dependency for ffsubsync, it is a required runtime dependency. As stated in the upstream README:
> First, make sure ffmpeg is installed.

Since ffsubsync is a Python project, it can only manage Python library dependencies and cannot handle system-level dependencies like the ffmpeg binary. That's why upstream requires users to install it manually.

In Nix, we need to explicitly declare all dependencies to ensure the program works correctly, which is why ffmpeg is included here.
