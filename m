From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [staging] ninja: 1.11.1 -> 1.12.1
Date: Sat, 13 Apr 2024 17:48:45 +0000
Message-ID: <303416.rc1564163293@nixpkgs.nixlore.dev>
In-Reply-To: <303416.rc1562890052@nixpkgs.nixlore.dev>
References: <303416@nixpkgs.nixlore.dev> <303416.rc1562890052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303416#discussion_r1564163293
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/ninja/default.nix b/pkgs/development/tools/build-managers/ninja/default.nix
> @@ -62,6 +48,10 @@ stdenv.mkDerivation rec {
>      CFLAGS="$CFLAGS_FOR_BUILD" \
>      CXXFLAGS="$CXXFLAGS_FOR_BUILD" \
>      LDFLAGS="$LDFLAGS_FOR_BUILD" \
> +
> +    # write rebuild args to file after bootstrap
> +    substituteInPlace configure.py --replace "subprocess.check_call(rebuild_args)" "open('rebuild_args','w').write(rebuild_args[0])"
> +

> I've updated it, please check.

The version update is accidentally dropped?
