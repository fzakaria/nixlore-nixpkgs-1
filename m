From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/acme: default to lets encrypt production URL instead of null, mention lets encrypt staging URI
Date: Wed, 07 Feb 2024 12:16:45 +0000
Message-ID: <270221.c1931926196@nixpkgs.nixlore.dev>
In-Reply-To: <270221@nixpkgs.nixlore.dev>
References: <270221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270221#issuecomment-1931926196
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do we only renew it or request a new one? If we only renew them, I don't think that is a big issue.

We create a new account in a new directory, don't renew (because that account does not have the previous certificate) and create a new certificate from scratch.

> It is already in [nixos-unstable-small](https://nixpk.gs/pr-tracker.html?pr=270221), so if we revert it now, anyone updating between now and when it lands in nixos-unstable gets this twice.

Yes, I know. Reasoning behind a potential revert was, that many users don't immediately update to the newest channel and as such, haven't encountered the new behavior yet /shrug

If no one else wants to do it, I can look into adding a release note for this and post about it in https://discourse.nixos.org/t/breaking-changes-announcement-for-unstable/17574
