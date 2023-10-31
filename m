From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] Make openai-triton/pytorch free again (and various fixes)
Date: Tue, 31 Oct 2023 15:20:11 +0000
Message-ID: <263048.rc1377765239@nixpkgs.nixlore.dev>
In-Reply-To: <263048.rc1372750072@nixpkgs.nixlore.dev>
References: <263048@nixpkgs.nixlore.dev> <263048.rc1372750072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263048#discussion_r1377765239
X-GitHub-Login: SomeoneSerge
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

I meant something like this: https://gist.github.com/SomeoneSerge/23334f258b1dc58d4bef3e0095174428 (`nix log /nix/store/wnlis3xdzsaab263wzh6r38x79w4g7mq-rapidjson-1.1.0.drv | gh gist create`)
