From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git-sim: init at 0.3.5
Date: Sun, 03 Nov 2024 11:57:55 +0000
Message-ID: <347640.rc1826965710@nixpkgs.nixlore.dev>
In-Reply-To: <347640.patch.1a6c8d507c27@nixpkgs.nixlore.dev>
References: <347640@nixpkgs.nixlore.dev> <347640.patch.1a6c8d507c27@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347640#discussion_r1826965710
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/manim/default.nix b/pkgs/development/python-modules/manim/default.nix
> @@ -205,6 +205,9 @@ buildPythonPackage rec {
>    postPatch = ''
>      substituteInPlace pyproject.toml \
>        --replace "--no-cov-on-fail --cov=manim --cov-report xml --cov-report term" ""
> +
> +    substituteInPlace manim/_config/default.cfg \
> +      --replace "ffmpeg_executable = ffmpeg" "ffmpeg_executable = ${ffmpeg}/bin/ffmpeg"

```suggestion
      --replace "ffmpeg_executable = ffmpeg" "ffmpeg_executable = ${lib.getExe ffmpeg}"
```
