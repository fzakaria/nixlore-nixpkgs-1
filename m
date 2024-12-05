From: "xinyangli" <xinyangli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ieda: init at 0-unstable-2024-10-11
Date: Thu, 05 Dec 2024 11:33:10 +0000
Message-ID: <338769.rc1871209142@nixpkgs.nixlore.dev>
In-Reply-To: <338769.rc1869994310@nixpkgs.nixlore.dev>
References: <338769@nixpkgs.nixlore.dev> <338769.rc1869994310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338769#discussion_r1871209142
X-GitHub-Login: xinyangli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ie/ieda/package.nix b/pkgs/by-name/ie/ieda/package.nix
> @@ -0,0 +1,112 @@
> [...]
> +    ninja
> +    flex
> +    bison
> +    zlib
> +  ];
> +
> +  cmakeFlags = [
> +    (lib.cmakeBool "CMD_BUILD" true)

I think it's at least used [here](https://gitee.com/oscc-project/iEDA/blob/master/src/apps/CMakeLists.txt#L4) and [here](https://gitee.com/oscc-project/iEDA/blob/master/CMakeLists.txt#L54), so we need this to avoid CMAKE_RUNTIME_OUTPUT_DIRECTORY been overridden (this project uses CMAKE_RUNTIME_OUTPUT_DIRECTORY as destination of executables). Not sure about why CMake warns this.
