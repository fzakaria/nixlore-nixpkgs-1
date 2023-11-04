From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qt5.qtbase: ignore hook propagated from buildPlatform
Date: Sat, 04 Nov 2023 05:46:36 +0000
Message-ID: <264964.rc1382339061@nixpkgs.nixlore.dev>
In-Reply-To: <264964.rc1381142201@nixpkgs.nixlore.dev>
References: <264964@nixpkgs.nixlore.dev> <264964.rc1381142201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264964#discussion_r1382339061
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/hooks/qtbase-setup-hook.sh b/pkgs/development/libraries/qt-5/hooks/qtbase-setup-hook.sh
> @@ -1,3 +1,9 @@
> +if (( "$targetOffset" <= 0 )); then

I found a better solution: compare the `stdenv` environment variable.  See latest push  e722e3e
