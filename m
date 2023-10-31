From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] Make openai-triton/pytorch free again (and various fixes)
Date: Tue, 31 Oct 2023 13:48:48 +0000
Message-ID: <263048.rc1377617799@nixpkgs.nixlore.dev>
In-Reply-To: <263048.rc1372750072@nixpkgs.nixlore.dev>
References: <263048@nixpkgs.nixlore.dev> <263048.rc1372750072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263048#discussion_r1377617799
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

I don't know how to check if the errors are "real" or not.
All I see is that the stable rapidjson derivation also has to skip valgrind.
From what I remember, the valgrind tests used to work, so that's why I put "# Due to some update in nixpkgs, valgrind is broken here".
I'm not too worried about rapidjson-unstable's valgrind test being skipped, as it's an unstable variant and this sort of thing happens, despite it being undesirable.
If you know how to check if the errors are real or not, let me know.
