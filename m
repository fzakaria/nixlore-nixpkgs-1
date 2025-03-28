From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] x2t: init at 8.3.2
Date: Fri, 28 Mar 2025 08:27:47 +0000
Message-ID: <338794.rc2018135686@nixpkgs.nixlore.dev>
In-Reply-To: <338794.patch.ea0b776f716a@nixpkgs.nixlore.dev>
References: <338794@nixpkgs.nixlore.dev> <338794.patch.ea0b776f716a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338794#discussion_r2018135686
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/x2/x2t/package.nix b/pkgs/by-name/x2/x2t/package.nix
> @@ -0,0 +1,617 @@
> [...]
> +}:
> +
> +let
> +  qmake = qt5.qmake;
> +  libv8 = nodejs.libv8;
> +  fixIcu = writeScript "fix-icu.sh" ''
> +    substituteInPlace \
> +      /build/source/Common/3dParty/icu/icu.pri \

`/build` is an implementation detail that isn't consistent (e.g. won't exist if building unsandboxed) and shouldn't be referenced anywhere. You probably want just `Common/3dParty/icu/icu.pri` (and same thing for all the other occurrences of `/build`
