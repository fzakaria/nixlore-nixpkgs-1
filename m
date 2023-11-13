From: "eryngion" <eryngion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] qt5: cross compile with a clean separation of build and host binaries
Date: Mon, 13 Nov 2023 22:07:56 +0000
Message-ID: <267311.rc1391757399@nixpkgs.nixlore.dev>
In-Reply-To: <267311.patch.4a18f10ec1e6@nixpkgs.nixlore.dev>
References: <267311@nixpkgs.nixlore.dev> <267311.patch.4a18f10ec1e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267311#discussion_r1391757399
X-GitHub-Login: eryngion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/hooks/qtbase-setup-hook.sh b/pkgs/development/libraries/qt-5/hooks/qtbase-setup-hook.sh
> @@ -56,7 +52,7 @@ qmakePathHook() {
>          QMAKEPATH="${QMAKEPATH}${QMAKEPATH:+:}$1"
>      fi
>  }
> -envBuildHostHooks+=(qmakePathHook)
> +envHostTargetHooks+=(qmakePathHook)

Maybe qmakePathHook should be run for both types of packages? Not sure yet.
