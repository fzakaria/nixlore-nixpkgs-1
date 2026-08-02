From: "luochen1990" <luochen1990@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/postgresql: add ensureDatabases.*.withOptions
Date: Sun, 02 Aug 2026 14:03:46 +0000
Message-ID: <339195.c5158395727@nixpkgs.nixlore.dev>
In-Reply-To: <339195@nixpkgs.nixlore.dev>
References: <339195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339195#issuecomment-5158395727
X-GitHub-Login: luochen1990
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> AFAIU the `options` part is a tombstone as soon as the DB is created, correct? I.e. if the DB exists and you change one of the options, nothing happens.
> 
> Doesn't seem very intuitive (or declarative!) to me.
> 
> I think the entire approach here is inherently flawed. Also, the reminder that the ensure* stuff caused major pain during the last two NixOS releases for the postgresql maintainers: #318777, #266270.
> 
> \I'd rather not merge.

In fact, as I have gradually deepened my understanding of NixOS recently, I have discovered that NixOS has never made a promise such as "the state after switching is the declared state". `switch-to-configuration-ng` reports `units_to_skip` after switching, and besides this, kernel-level changes are also the reason why you have to reboot for them to take effect.

Of course, while these cannot guarantee that "the system state is as expected after a switch", they can guarantee that "the system state is as expected after a reboot", whereas this PR only guarantees that "the system state is as expected after a new installation". There is certainly a degree of difference in this, but I simply want to emphasize that there is never absolute declarativeness; we are merely approaching that direction and have made compromises in many places. This compromise was not introduced by this PR, but has been happening continuously since the inception of the NixOS project, occurring from the moment you install a brand new NixOS system (recall the init password, host key, etc.). We have absolutely no reason to make a decision based on this single reason of "extreme fundamentalism".

I believe the best way to address the current situation where "installing certain software that depends on PostgreSQL databases is painful" is to **rename this option, acknowledging that it only helps resolve issues during initial installation**, rather than ensuring any subsequent state.

In fact, since this PR hasn't been merged yet, I have written a standalone NixOS module for myself to specifically handle this task. Although it only requires a one-time manual operation during a system installation, and writing a dedicated module for this seems to have a low ROI, I certainly don't want to have to keep a notebook to remember "next time I install this software, remember to run this command"—after all, not having to do such things is one of the core reasons I chose to use NixOS :)
