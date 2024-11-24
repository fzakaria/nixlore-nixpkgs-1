From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boost: fix build for non x86_64 hostPlatforms
Date: Sun, 24 Nov 2024 09:56:14 +0000
Message-ID: <358590.rc1855410161@nixpkgs.nixlore.dev>
In-Reply-To: <358590.rc1855335885@nixpkgs.nixlore.dev>
References: <358590@nixpkgs.nixlore.dev> <358590.rc1855335885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358590#discussion_r1855410161
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/boost/generic.nix b/pkgs/development/libraries/boost/generic.nix
> @@ -64,6 +64,7 @@ let
>      "link=${link}"
>      "-sEXPAT_INCLUDE=${expat.dev}/include"
>      "-sEXPAT_LIBPATH=${expat.out}/lib"
> +    "define=BOOST_STACKTRACE_LIBCXX_RUNTIME_MAY_CAUSE_MEMORY_LEAK"

We disable the stacktrace from exception feature in the other line added in this commit in case `libcxx` is used. I don't understand why this has to be set when libstdc++ is used, but hopefully upstream will clarify (https://github.com/boostorg/stacktrace/issues/163#issuecomment-2495857604).
