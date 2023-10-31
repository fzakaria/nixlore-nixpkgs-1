From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] Make openai-triton/pytorch free again (and various fixes)
Date: Tue, 31 Oct 2023 18:32:52 +0000
Message-ID: <263048.rc1378021136@nixpkgs.nixlore.dev>
In-Reply-To: <263048.rc1372750072@nixpkgs.nixlore.dev>
References: <263048@nixpkgs.nixlore.dev> <263048.rc1372750072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263048#discussion_r1378021136
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/rapidjson/unstable.nix b/pkgs/development/libraries/rapidjson/unstable.nix
> @@ -30,6 +30,9 @@ stdenv.mkDerivation rec {
>        url = "https://git.alpinelinux.org/aports/plain/community/rapidjson/do-not-include-gtest-src-dir.patch?id=9e5eefc7a5fcf5938a8dc8a3be8c75e9e6809909";
>        hash = "sha256-BjSZEwfCXA/9V+kxQ/2JPWbc26jQn35CfN8+8NW24s4=";
>      })
> +
> +    # Due to some update in nixpkgs, valgrind is broken here

It's specifically ``ParseNumber_NormalPrecisionError`` in ``readertest``.
Working on it. Might just have to strip it out or tell valgrind to ignore it though.
