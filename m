From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/acme: default to lets encrypt production URL instead of null, mention lets encrypt staging URI
Date: Wed, 07 Feb 2024 14:00:49 +0000
Message-ID: <270221.c1932112359@nixpkgs.nixlore.dev>
In-Reply-To: <270221@nixpkgs.nixlore.dev>
References: <270221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270221#issuecomment-1932112359
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We create a new account in a new directory, don't renew (because that account does not have the previous certificate) and create a new certificate from scratch.

okay, thanks for the clarification

> Yes, I know. Reasoning behind a potential revert was, that many users don't immediately update to the newest channel and as such, haven't encountered the new behavior yet /shrug

I expect that most people do not set this record and the breakage should be minimal.

---

If changes of the account hash are of concern, we should probably assert it in tests/acme.nix, right?

Quickly did that in #286999 so that we notice this the next time :)
