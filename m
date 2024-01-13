From: "makefu" <makefu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: set up base directories & override.config.php with tmpfiles
Date: Sat, 13 Jan 2024 00:09:42 +0000
Message-ID: <280600.rc1451043147@nixpkgs.nixlore.dev>
In-Reply-To: <280600.patch.90787dbe89db@nixpkgs.nixlore.dev>
References: <280600@nixpkgs.nixlore.dev> <280600.patch.90787dbe89db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280600#discussion_r1451043147
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2405.section.md b/nixos/doc/manual/release-notes/rl-2405.section.md
> @@ -160,6 +160,8 @@ The pre-existing [services.ankisyncd](#opt-services.ankisyncd.enable) has been m
>  - `services.zfs.zed.enableMail` now uses the global `sendmail` wrapper defined by an email module
>    (such as msmtp or Postfix). It no longer requires using a special ZFS build with email support.
>  
> +- `nextcloud-setup.service` no longer changes the group of each file & directory inside `/var/lib/nextcloud/{config,data,store-apps}` if one of these directories has the wrong owner group. This was part of transitioning the group used for `/var/lib/nextcloud`, but isn't necessary anymore.

i am hugely in favour of this change, i have /var/lib/nextcloud/data mounted on a samba share which results in thousands of "cannot change ownership" logs plus a 10+ minute startup time
