From: "reedrw" <reedrw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] i3lock-fancy: unstable-2018-11-25 -> unstable-2023-04-28
Date: Sun, 24 Mar 2024 22:57:28 +0000
Message-ID: <297859.rc1536930496@nixpkgs.nixlore.dev>
In-Reply-To: <297859.rc1536870417@nixpkgs.nixlore.dev>
References: <297859@nixpkgs.nixlore.dev> <297859.rc1536870417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297859#discussion_r1536930496
X-GitHub-Login: reedrw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/i3/lock-fancy.nix b/pkgs/applications/window-managers/i3/lock-fancy.nix
> @@ -1,39 +1,33 @@
> [...]
> -      -e "s|awk -F|${gawk}/bin/awk -F|" \
> -      -e "s| awk | ${gawk}/bin/awk |" \
> -      -e "s|i3lock -i |${i3lock-color}/bin/i3lock-color -i |" \
>        -e 's|icon="/usr/share/i3lock-fancy/icons/lockdark.png"|icon="'$out'/share/i3lock-fancy/icons/lockdark.png"|' \
>        -e 's|icon="/usr/share/i3lock-fancy/icons/lock.png"|icon="'$out'/share/i3lock-fancy/icons/lock.png"|' \
> -      -e "s|getopt |${getopt}/bin/getopt |" \
> -      -e "s|fc-match |${fontconfig.bin}/bin/fc-match |" \
>        -e "s|shot=(import -window root)|shot=(${scrot}/bin/scrot -z -o)|"

Yeah, it's probably better we don't do stuff like this. Maybe just make the command overrideable?
