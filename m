From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] netbox: 3.7.8 -> 4.1.3
Date: Wed, 06 Nov 2024 15:05:42 +0000
Message-ID: <331750.c2460005076@nixpkgs.nixlore.dev>
In-Reply-To: <331750@nixpkgs.nixlore.dev>
References: <331750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331750#issuecomment-2460005076
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We probably want to save the version of netbox somewhere in /var/lib/netbox a d when that changes invalidate the static cache.

We're actually already doing that here: https://github.com/NixOS/nixpkgs/blob/71408df70fd5bfbc0e5fc3776a942e2b0b93dad6/nixos/modules/services/web-apps/netbox.nix#L301-L303

The issue was that old files were not cleared, and it seems upstream's `upgrade.sh` script doesn't do it either: https://github.com/netbox-community/netbox/blob/58bc3884578a98595b02d7d7412c83d41fc7bbfa/upgrade.sh#L100-L101

> Or can we use a cheap symlink?

That's a great suggestion, I was thinking of putting the hash in order for the upgrade script to be run when plugins are added, but the symlink is probably even simpler. Thanks!

> or maybe we can build it at runtime like paperless-ngx does

I'm not completely sure of the advantages / drawbacks of doing that, but I actually didn't know of the `--clear` option, which is exactly what I was looking for for a quick fix!
