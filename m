From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boost: fix build for non x86_64 hostPlatforms
Date: Sun, 24 Nov 2024 10:30:13 +0000
Message-ID: <358590.rc1855417027@nixpkgs.nixlore.dev>
In-Reply-To: <358590.rc1855335885@nixpkgs.nixlore.dev>
References: <358590@nixpkgs.nixlore.dev> <358590.rc1855335885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358590#discussion_r1855417027
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/boost/generic.nix b/pkgs/development/libraries/boost/generic.nix
> @@ -64,6 +64,7 @@ let
>      "link=${link}"
>      "-sEXPAT_INCLUDE=${expat.dev}/include"
>      "-sEXPAT_LIBPATH=${expat.out}/lib"
> +    "define=BOOST_STACKTRACE_LIBCXX_RUNTIME_MAY_CAUSE_MEMORY_LEAK"

I guess it’s harmless? But this also suggests that another option would be to just disable the `backtrace` variant on the problematic platforms; not sure if that would be better or not.
