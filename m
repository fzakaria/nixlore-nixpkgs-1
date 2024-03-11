From: "tmuehlbacher" <tmuehlbacher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] polkit: 123 -> 124
Date: Mon, 11 Mar 2024 20:10:36 +0000
Message-ID: <295087.rc1520370644@nixpkgs.nixlore.dev>
In-Reply-To: <295087.rc1520315832@nixpkgs.nixlore.dev>
References: <295087@nixpkgs.nixlore.dev> <295087.rc1520315832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295087#discussion_r1520370644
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

I think for systemd to use it, it would have to be in a link farm in `/etc/sysusers.d` but that dir doesn't exist on my system on unstable at least?
