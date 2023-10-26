From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] tomb: 2.9 -> 2.10
Date: Thu, 26 Oct 2023 18:07:58 +0000
Message-ID: <261750.rc1373550990@nixpkgs.nixlore.dev>
In-Reply-To: <261750@nixpkgs.nixlore.dev>
References: <261750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261750#discussion_r1373550990
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/tomb/fix-sudo-path.patch b/pkgs/os-specific/linux/tomb/fix-sudo-path.patch
> @@ -0,0 +1,46 @@
> [...]
> + 				${pescmd} ${@}
> +@@ -137,7 +137,7 @@ _sudo() {
> + 		command -v gettext 1>/dev/null 2>/dev/null && msg="$(gettext -s "$msg")"
> + 		msg=${(S)msg//::1*::/$USER}
> + 		[[ -n "$SUDO_ASKPASS" ]] && local sudo_askpass="--askpass"
> +# Calls the sudo binary path specified in $SUDO
> +-		sudo $sudo_askpass -p "
> ++		$SUDO $sudo_askpass -p "

This looks like it could be submitted upstream
