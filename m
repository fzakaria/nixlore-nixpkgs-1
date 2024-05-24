From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] hareHook: init
Date: Fri, 24 May 2024 02:11:47 +0000
Message-ID: <295155.rc1612599569@nixpkgs.nixlore.dev>
In-Reply-To: <295155.patch.b0fcfa88cf11@nixpkgs.nixlore.dev>
References: <295155@nixpkgs.nixlore.dev> <295155.patch.b0fcfa88cf11@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295155#discussion_r1612599569
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/hare/setup-hook.sh b/pkgs/by-name/ha/hare/setup-hook.sh
> @@ -1,9 +1,36 @@
> [...]
> +'
> +readonly hareInfoPhase='
> +echoCmd "HARECACHE" "$HARECACHE"
> +echoCmd "HAREPATH" "$HAREPATH"
> +echoCmd "hare" "$(command -v hare)"
> +echoCmd "hare-native" "$(command -v hare-native)"
> +'
> +prePhases="hareSetStdlibPhase hareInfoPhase"

i think this should be `prePhases+= ...`, i.e. append instead of assign.
