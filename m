From: "vs49688" <vs49688@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/shairport-sync: fix dbus support
Date: Fri, 29 Dec 2023 06:51:11 +0000
Message-ID: <276693.rc1438057396@nixpkgs.nixlore.dev>
In-Reply-To: <276693.rc1437989088@nixpkgs.nixlore.dev>
References: <276693@nixpkgs.nixlore.dev> <276693.rc1437989088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276693#discussion_r1438057396
X-GitHub-Login: vs49688
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/shairport-sync.nix b/nixos/modules/services/networking/shairport-sync.nix
> @@ -6,6 +6,37 @@ let
>  
>    cfg = config.services.shairport-sync;
>  
> +  # This is based off the upstream versions, but they can't be used directly because

It's a tad more involved. `shairport-sync` is built with `--without-configfiles` meaning the dbus and sample config files aren't installed. 

Compiling without `--without-configfiles` requires a patch to the build system (I have all this in a branch somewhere, just not on this pc otherwise I'd paste it).

Then there's actually two dbus policies:
* DBUS - https://github.com/mikebrady/shairport-sync/blob/master/scripts/shairport-sync-dbus-policy.conf
* MPRIS - https://github.com/mikebrady/shairport-sync/blob/master/scripts/shairport-sync-mpris-policy.conf

I've merged them into a single file in this PR.

Patching them is probably a simple `s/shairport-sync/${user}/g`, but I haven't checked.

Another option is to simply remove the ability to set the user/group, and force it to `shairport-sync` so the upstream policies can be used directly.
