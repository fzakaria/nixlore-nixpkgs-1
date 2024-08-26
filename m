From: "Andy3153" <Andy3153@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] filesystems: fix values with spaces or tabs in their name
Date: Mon, 26 Aug 2024 16:38:18 +0000
Message-ID: <336817.c2310619184@nixpkgs.nixlore.dev>
In-Reply-To: <336817@nixpkgs.nixlore.dev>
References: <336817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336817#issuecomment-2310619184
X-GitHub-Login: Andy3153
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> that mount with spaces on boot was failing

Funny part is you don't even have to reboot. After rebuilding and having the systemd mount unit fail while Nix tries to switch to the new generation, a while later (3-5 mins) your WM/DE will get killed and you'll get dropped in emergency mode right then and there surprisingly, and you can go and edit, for the current boot with `systemctl edit --runtime <name>.mount`, the systemd mount unit and make it start `graphical.target` back again if you want to get your system back working without rebooting for some reason.

> why not create a test to check to that the issue that you're trying to resolve with this PR is not present?

How would I go about it? If `ls /dev/disk/by-partlabel` shows `'label\x20with\x20spaces'`, that's exactly what the `Mount.What` field expects in the mount unit. Pretty weird that the mount units are that inflexible, not escaping those characters, pretty weird, in the first place, that udev names entries in `/dev/disk/by-*` with a literal unescaped space escape sequence.

What would I have to do? AFAIK `systemd-fstab-generator` regenerates the mount units after the fstab is rewritten, and I believe after `systemctl daemon-reload` is run (that sounds like the most logical thing that triggers it). So that is all during (or after? not really sure on the rebuilding procedure) the rebuild. Isn't that pretty much out of the reach of Nix?

How I see it, all you can do in Nix is make sure these things get picked up right by the other stuff, but do correct me if I'm wrong or I didn't understand it correctly yet again
