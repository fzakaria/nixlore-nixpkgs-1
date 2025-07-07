From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] postgresql_18: init at 18beta1
Date: Mon, 07 Jul 2025 13:50:54 +0000
Message-ID: <411958.c3045278416@nixpkgs.nixlore.dev>
In-Reply-To: <411958@nixpkgs.nixlore.dev>
References: <411958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411958#issuecomment-3045278416
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Given that there's another PR for the issue above, I'll quickly respond to

> I had a look at this - and I think we actually expose the builder well already. That's because the arguments passed via the <major>.nix files (version, rev, hash) are part of the .override interface. Thus, we don't need to go back to overrideAttrs hackery, but can just do this (current latest commit on postgres' master):

I've seen tricks like this already where people did stuff like `linux_6_11.override { /* src for a git rev of an early 6.12 */ }` that sparked frustrations when the `linux_6_11` symbol got removed eventually.
Granted, the removal cadence is a different one for postgresql and less prone to these issues in contrast to a non-longterm kernel minor, but I do have my reservations about this ever since.

Also, with versioned attributes, this could easier lead to confusion such as assuming that it's essentialyl a modified v18 which isn't necessarily the case.

So yes, I think I'd actually prefer exposing the builder.
