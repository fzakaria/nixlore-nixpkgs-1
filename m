From: "0n-s" <0n-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: umask from `/etc/login.defs` is not applied
Date: Wed, 09 Oct 2024 16:20:26 +0000
Message-ID: <346922.c2402768847@nixpkgs.nixlore.dev>
In-Reply-To: <346922@nixpkgs.nixlore.dev>
References: <346922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/346922#issuecomment-2402768847
X-GitHub-Login: 0n-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Switching to `077` could be disruptive to users that are inadvertently relying on `022` in scripts/etc, so I think we should consider putting this change behind a `stateVersion` check, even though it is a bugfix.

I don't think it's necessary since the kinds of scripts that generally accidentally rely on umasks, like cronjobs, do not login (i.e. umask remains at kernel default 022, meaning that those scripts won't need to be checked). I think it's highly unlikely to cause problems, but it can't hurt, even if I do think the possibility for regressions there is mostly theoretical.

But if you do go through with the `stateVersion` check, then…

> We can add an option so that users on an old `stateVersion` can upgrade safely.

…yes, please provide this.
