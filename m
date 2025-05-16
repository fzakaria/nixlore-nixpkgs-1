From: "hustlerone" <hustlerone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/luksroot: Add option for password unlock retries + fix annoying issue
Date: Fri, 16 May 2025 07:15:19 +0000
Message-ID: <407078.c2885857976@nixpkgs.nixlore.dev>
In-Reply-To: <407078@nixpkgs.nixlore.dev>
References: <407078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407078#issuecomment-2885857976
X-GitHub-Login: hustlerone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm talking about "not being able to reach emergency mode at all without editing cmdline", because we set tries=0, deviating from the defaults users would expect.

And the greater proportion of users who have no idea about systemd will be **baffled** about the fact that they have to put their password right in 3 tries or else they have to reboot.

This specific "quirk" (default behavior) has been grinding my gears for quite a while. I really don't like the appeal to default behavior, since not only it doesn't match the behavior with scripted initrd, it only causes confusion and frustration since this is not what the user would expect when unlocking their system in almost every single distro out there.

And besides, it only sets a limit on attempts. It's only going to be useful for optional drives and if you want to unlock a machine remotely through a password (to limit bruteforce attacks, this is the only good usecase I can think of).


If you want, we can compromise on a general attribute that, if set, will append `tries=X` to all disks. I just find this to be an avoidable issue to the greater majority of users since, again, all `tries=X ` does is make it fail if you go over an X amount of tries (except if X is 0, then it's infinite.)
