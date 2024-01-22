From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Perlless Activation
Date: Mon, 22 Jan 2024 21:13:04 +0000
Message-ID: <270727.c1904826930@nixpkgs.nixlore.dev>
In-Reply-To: <270727@nixpkgs.nixlore.dev>
References: <270727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270727#issuecomment-1904826930
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does sysuser has it's own equivalent of /var/lib/nixos/uid-map to ensure stable uids or are users expected to persist /etc/passwd?

You mean in an impermanence setup? 

If `/etc`is persistent (i.e. in a "permanence" setup), sysusers does not change the UIDs of already existing users.

If you're using impermanence, you probably want to use static users anways. If the derivation that creates the static users is reproducible, this should all work as desired. 

If this isn't enough, we can still implement something like `/var/lib/nixos/uid-map` by setting the ID field in sysusers.d to an absolute path pointing to a file that contains the permissions for the users. See https://www.freedesktop.org/software/systemd/man/latest/sysusers.d.html#ID
