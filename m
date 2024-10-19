From: "eliasp" <eliasp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fwupd-refresh: sometimes causes activation to fail (probably on version upgrade
Date: Sat, 19 Oct 2024 22:28:08 +0000
Message-ID: <288598.c2424247974@nixpkgs.nixlore.dev>
In-Reply-To: <288598@nixpkgs.nixlore.dev>
References: <288598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/288598#issuecomment-2424247974
X-GitHub-Login: eliasp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've seen this happen quite often by now and I believe only in cases of rollbacks, when an upgrade failed.

This is also the only scenario where it would make sense to me, to have an older client (`fwupd-refresh.service` - the one of the previous generation that's re-activated) talk to a newer server (`fwupd.service` - the one of the current generation still running).

But then again the question is, why is `fwupd-refresh.service` restarted at all, since it's supposed to be timer activated through `fwupd-refresh.timer` and should be IMHO completely ignored by an upgrade/rollback?
