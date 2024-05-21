From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blueman: wrap binary only once
Date: Tue, 21 May 2024 12:25:53 +0000
Message-ID: <312856.r2068491165@nixpkgs.nixlore.dev>
In-Reply-To: <312856@nixpkgs.nixlore.dev>
References: <312856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312856#pullrequestreview-2068491165
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This doesn't work. The wrapGAppsHook3 args are missing.
```
makeCWrapper '/nix/store/df40wh0zxwflg28bnwdbxr3y7acizg9w-blueman-2.4.1/bin/.blueman-adapters-wrapped' \
    --inherit-argv0 \
    --prefix 'PATH' ':' '/nix/store/k3701zl6gmx3la7y4dnflcvf3xfy88kh-python3-3.11.9/bin:/nix/store/df40wh0zxwflg28bnwdbxr3y7acizg9w-blueman-2.4.1/bin' \
    --set 'PYTHONNOUSERSITE' 'true' \
    --prefix 'PATH' ':' '/nix/store/lfxnwbhz9b4inwqzr525kabns22x32da-dnsmasq-2.90/bin:/nix/store/rnlzflrbnbb5d8lpb9cnmnqdm850xvmd-dhcpcd-10.0.6/bin:/nix/store/jp88pjf36i6zjlxxnasyyi6lic6ixgzy-iproute2-6.8.0/bin' \
    --suffix 'PATH' ':' '/nix/store/m559awg8r31zq567li04252z2pcxhgnw-xdg-utils-1.2.1/bin'
```
You may need to declare makeWrapperArgs in one way. Alternatively you may want to refactor this derivation to `python3Packages.buildPythonApplication`, which is more standardized.
