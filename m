From: "dpc" <dpc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PGP smartcard (yubikey) disappears after a while
Date: Sun, 21 Sep 2025 18:51:48 +0000
Message-ID: <340050.c3316190147@nixpkgs.nixlore.dev>
In-Reply-To: <340050@nixpkgs.nixlore.dev>
References: <340050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/340050#issuecomment-3316190147
X-GitHub-Login: dpc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure if this is the case here, but seems like ykman conflicts with gpg's access to my yubikey. Whichever is tried first blocks the other one. This is a `scdaemon` and `pcscd` issue, I think? I just did `sudo killall -9 scdaemon gpg-agent pcscd` and my `gpg --card-status` started working again. There seem to be some similar issues/stories w.r.t these two conflicting: https://github.com/LudovicRousseau/CCID/issues/146 and https://github.com/NixOS/nixpkgs/issues/349249
