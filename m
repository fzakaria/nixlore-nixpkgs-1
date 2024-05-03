From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "dbus: Switch default implementation to broker"
Date: Fri, 03 May 2024 09:11:05 +0000
Message-ID: <307731.c2092612041@nixpkgs.nixlore.dev>
In-Reply-To: <307731@nixpkgs.nixlore.dev>
References: <307731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307731#issuecomment-2092612041
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > I fully support the temporary reversal of this change. However, unstable users who rely on automatic updates and remote updates may be a little unlucky 😋
> > 
> > 
> > Hi, it's me, unlucky 😅 Activating a new NixOS profile (via `deploy-rs`) freezes after stopping `dbus-broker.service` and I eventually get dropped into a blank terminal.
> 
> Did you encounter the same issue while the first switch (from dbus to dbus-broker) happened, too? Do you encounter it today, when switching from dbus to dbus-broker?

I also got a blackscreen after hitting `switch` now. By login in a new tty and `tmux attach`, I can confirm the activation script tried to stop `dbus-broker.service`. A reboot can fix it, but with the cost of losing several minutes of data in GUI apps. I did not run into any issue when upgrading from dbus to dbus-broker, which was landed in nixos-unstable for quite a while. I don't remember if I did a `nixos-rebuild switch` or a `boot` for that upgrade. ~~Ironically, the reversion gives another chance for previously lucky ones to become unlucky, since the motivation of this PR is to fix upgrading failures, should we revert this PR again for the same reason?~~
