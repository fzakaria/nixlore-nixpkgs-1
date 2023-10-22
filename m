From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Meson: refactor
Date: Sun, 22 Oct 2023 10:33:35 +0000
Message-ID: <262368.rc1367879744@nixpkgs.nixlore.dev>
In-Reply-To: <262368.rc1367820658@nixpkgs.nixlore.dev>
References: <262368@nixpkgs.nixlore.dev> <262368.rc1367820658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262368#discussion_r1367879744
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/meson/setup-hook.sh b/pkgs/by-name/me/meson/setup-hook.sh
> @@ -1,31 +1,43 @@
> [...]
> -        --includedir=${!outputInclude}/include \
> -        --mandir=${!outputMan}/share/man --infodir=${!outputInfo}/share/info \
> -        --localedir=${!outputLib}/share/locale \
> -        -Dauto_features=${mesonAutoFeatures:-enabled} \
> -        -Dwrap_mode=${mesonWrapMode:-nodownload} \
> -        $mesonFlags"
> -
> -    mesonFlags="${crossMesonFlags+$crossMesonFlags }--buildtype=${mesonBuildType:-plain} $mesonFlags"

Bash dark magic. 

The code `${X+Y}` means "if X is not empty then returns Y".
In the case above, it is merely saying "if crossMesonFlags is not empty, put a whitespace after it".
