From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nextcloud upgrade from 28 to 29 fails because of the Files app
Date: Sun, 30 Jun 2024 10:10:33 +0000
Message-ID: <322621.c2198507075@nixpkgs.nixlore.dev>
In-Reply-To: <322621@nixpkgs.nixlore.dev>
References: <322621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/322621#issuecomment-2198507075
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just a bunch of notes:

* The error happens if the compatibility check of Nextcloud against the files app fails (i.e. if files is only compatible with older/newer nextclouds than available).
* The NC version detected here comes from `version.php` in Nextcloud. I.e. when a new Nextcloud is running nextcloud-setup, the version should be correct: https://github.com/nextcloud/server/blob/b77c151f5bc041c089e5f07e3df5f9c1e3c1f1d7/lib/private/legacy/OC_Util.php#L274
* This is probably happening in the `occ upgrade`-command. This `cd`s into the `webroot` storepath, i.e. the newly deployed Nextcloud.

So, for now, I'd rule out a weird timing issue (not 100% sure though).

@gianmarcogg03 there are multiple directories with Nextcloud apps installed. You can find those listed in your `/var/lib/nextcloud/config/config.php` below `apps_paths`. Can you check please if there are multiple directories containing a directory `files`? If so, can you check the `appinfo/info.xml` of each and share the tags inside `<dependencies>`?
