From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sshd: don't set KDF rounds for host keys
Date: Fri, 20 Jun 2025 10:14:13 +0000
Message-ID: <415385.c2990748346@nixpkgs.nixlore.dev>
In-Reply-To: <415385@nixpkgs.nixlore.dev>
References: <415385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415385#issuecomment-2990748346
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I like this simplification and agree with the rationale. Is there a way to inform users who have set rounds that it no longer does anything?

That's not so easy: The set of `ssh-keygen` options is implemented as simple attrset without `rounds` itsself being an explicit option, so we can't just use `mkRemovedOptionModule` or similar.

On the other hand, `rounds` never did anything, so its "users" won't see any change.  Even a typo (like `..hostKeys = [ { raunds = 123; ... } ];`) goes unnoticed here.  Whoever uses it can continue using it without any change in behaviour.  This PR just drops code that uses `rounds` to do nothing, and ensures `rounds` is no longer advertised via the option's `example`.
