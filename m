From: "tmuehlbacher" <tmuehlbacher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] polkit: 123 -> 124
Date: Mon, 11 Mar 2024 19:53:09 +0000
Message-ID: <295087.rc1520351407@nixpkgs.nixlore.dev>
In-Reply-To: <295087.rc1520315832@nixpkgs.nixlore.dev>
References: <295087@nixpkgs.nixlore.dev> <295087.rc1520315832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295087#discussion_r1520351407
X-GitHub-Login: tmuehlbacher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/polkit/default.nix b/pkgs/development/libraries/polkit/default.nix
> @@ -112,6 +117,7 @@ stdenv.mkDerivation rec {
>      "--datadir=${system}/share"
>      "--sysconfdir=/etc"
>      "-Dsystemdsystemunitdir=${placeholder "out"}/lib/systemd/system"
> +    "-Dsystemdsysusersdir=${placeholder "out"}/lib/sysusers.d"
>      "-Dpolkitd_user=polkituser" #TODO? <nixos> config.ids.uids.polkituser

I am not entirely sure. There is `systemd.sysusers.enable` but it's marked as experimental and is `false` by default. I don't think there is anything to change, we just ship an additional file in the package, other packages are also doing so. Unless some script scrapes packages for files in those paths? grepping for `sysusers.d` in nixpkgs doesn't yield much or much interesting stuff.
