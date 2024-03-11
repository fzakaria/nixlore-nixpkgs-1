From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] polkit: 123 -> 124
Date: Mon, 11 Mar 2024 20:02:01 +0000
Message-ID: <295087.rc1520361325@nixpkgs.nixlore.dev>
In-Reply-To: <295087.rc1520315832@nixpkgs.nixlore.dev>
References: <295087@nixpkgs.nixlore.dev> <295087.rc1520315832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295087#discussion_r1520361325
X-GitHub-Login: jtojnar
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

I would expect systemd itself to use those files but maybe that is not enabled in NixOS yet. I have also seen some packages removing the file (e.g. knotdns). No idea if it is necessary.
