From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qt5.qtbase: ignore hook propagated from buildPlatform
Date: Fri, 03 Nov 2023 05:26:55 +0000
Message-ID: <264964.rc1381173159@nixpkgs.nixlore.dev>
In-Reply-To: <264964.rc1381142201@nixpkgs.nixlore.dev>
References: <264964@nixpkgs.nixlore.dev> <264964.rc1381142201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264964#discussion_r1381173159
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/hooks/qtbase-setup-hook.sh b/pkgs/development/libraries/qt-5/hooks/qtbase-setup-hook.sh
> @@ -1,3 +1,9 @@
> +if (( "$targetOffset" <= 0 )); then

No, I think it was a mistake to have `strictDeps` be opt-in.

Also, the `qtbase-setup-hook` is only allowed to run once per dependency outpath, but a dependency outpath can appear more than once with *different $hostOffset values*.

I think this fix is too important to allow it to be muted by default.  And the failure modes of the problem it fixes are an incredible pain to hunt down.
