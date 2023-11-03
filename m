From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qt5.qtbase: ignore hook propagated from buildPlatform
Date: Fri, 03 Nov 2023 05:33:54 +0000
Message-ID: <264964.rc1381175867@nixpkgs.nixlore.dev>
In-Reply-To: <264964.rc1381142201@nixpkgs.nixlore.dev>
References: <264964@nixpkgs.nixlore.dev> <264964.rc1381142201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264964#discussion_r1381175867
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/hooks/qtbase-setup-hook.sh b/pkgs/development/libraries/qt-5/hooks/qtbase-setup-hook.sh
> @@ -1,3 +1,9 @@
> +if (( "$targetOffset" <= 0 )); then

> Also, the `qtbase-setup-hook` is only allowed to run once per dependency outpath, but a dependency outpath can appear more than once with _different $hostOffset values_.

This means that the existing code is very sensitive to the order that dependencies appear in.  It's really bad.
