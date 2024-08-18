From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] treewide: support structuredAttrs in setup hooks (part 2)
Date: Sun, 18 Aug 2024 23:50:07 +0000
Message-ID: <335666.rc1721090742@nixpkgs.nixlore.dev>
In-Reply-To: <335666.patch.1bcca7d66b0a@nixpkgs.nixlore.dev>
References: <335666@nixpkgs.nixlore.dev> <335666.patch.1bcca7d66b0a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335666#discussion_r1721090742
X-GitHub-Login: philiptaron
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

Because these are multiple `prependToVar` calls, I think you need to reverse the order of the prepend calls: `CONFIG+=nostrip` first, followed by `CONFIG+=debug` or release, then finally the other ones that are first in this diff.

Maybe it doesn't matter though.
