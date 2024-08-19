From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] treewide: support structuredAttrs in setup hooks (part 2)
Date: Mon, 19 Aug 2024 07:50:17 +0000
Message-ID: <335666.rc1721351563@nixpkgs.nixlore.dev>
In-Reply-To: <335666.rc1721090742@nixpkgs.nixlore.dev>
References: <335666@nixpkgs.nixlore.dev> <335666.rc1721090742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335666#discussion_r1721351563
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/hooks/qmake-hook.sh b/pkgs/development/libraries/qt-5/hooks/qmake-hook.sh
> @@ -1,40 +1,36 @@
> [...]
> +        prependToVar qmakeFlags "CONFIG+=release"
>      fi
>  
>      # do the stripping ourselves (needed for separateDebugInfo)
> -    qmakeFlags+=( "CONFIG+=nostrip" )
> -
> -    qmakeFlags+=( "${qmakeFlags_orig[@]}" )
> +    prependToVar qmakeFlags "CONFIG+=nostrip"

Right, I thought about that, but wanted to make the diff easier to read. I'll assume it doesn't matter.

The [qmake manual](https://doc.qt.io/qt-5/qmake-variable-reference.html#config) doesn't indicate any order-dependence for `nostrip`. It does mention the order of debug and release, if both specified, though. So I think we should be good.
