From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] aegisub: 3.3.3 -> feature_11
Date: Fri, 05 Apr 2024 03:42:52 +0000
Message-ID: <301606.rc1552784288@nixpkgs.nixlore.dev>
In-Reply-To: <301606.patch.e696d45c4d9b@nixpkgs.nixlore.dev>
References: <301606@nixpkgs.nixlore.dev> <301606.patch.e696d45c4d9b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301606#discussion_r1552784288
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/aegisub/default.nix b/pkgs/applications/video/aegisub/default.nix
> @@ -2,162 +2,214 @@
> [...]
> -    export FORCE_GIT_VERSION=${version}
> -    # Workaround for a Nixpkgs bug; remove when the fix arrives
> -    mkdir build-dir
> -    cd build-dir
> -    cmake -DCMAKE_INSTALL_PREFIX=$out ..
> +    mkdir -p build
> +    echo "#define BUILD_GIT_VERSION_NUMBER 0" > build/git_version.h
> +    echo """#define BUILD_GIT_VERSION_STRING \"${full_version}\"""" >> build/git_version.h

Can it be put in a patch using `substitute`?
