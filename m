From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/i18n: non UTF-8 locales are broken
Date: Thu, 08 May 2025 09:11:48 +0000
Message-ID: <404758.c2862330912@nixpkgs.nixlore.dev>
In-Reply-To: <404758@nixpkgs.nixlore.dev>
References: <404758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/404758#issuecomment-2862330912
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But for now, you could still use supportedLocales

That's what I was doing, I tried switching because nix was yelling at me for it and promptly ran into this issue.

The "magic" that's trying to "fix" locale names should really be deleted entirely, and the sooner it happens, the better.

As it is it only makes things confusing since the error message already gives you the full list of *exact* spellings of valid locales and now copying even an UTF-8 variant directly from that list ends up being wrong (it gets turned into e.g. `en_US.UTF-8/UTF-8/UTF-8`). The main difference is that it's *possible* to specify UTF-8 locales by stripping out the `/UTF-8`, but not locales with other encodings.
