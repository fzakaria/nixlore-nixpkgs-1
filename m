From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [staging] ninja: 1.11.1 -> 1.12.1
Date: Fri, 12 Apr 2024 19:15:11 +0000
Message-ID: <303416.rc1563065934@nixpkgs.nixlore.dev>
In-Reply-To: <303416.rc1562890052@nixpkgs.nixlore.dev>
References: <303416@nixpkgs.nixlore.dev> <303416.rc1562890052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303416#discussion_r1563065934
X-GitHub-Login: JohnRTitor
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

The *patch* is not applied anymore, so it makes sense to move the snippet from postPatch to buildPhase. 

Additionally ninja can not build at all without this substituteInPlace command, even with or without the patch applied.
