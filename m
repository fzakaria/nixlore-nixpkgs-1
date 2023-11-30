From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacs: set 29 as default version and remove 28
Date: Thu, 30 Nov 2023 14:54:35 +0000
Message-ID: <270558.c1833939470@nixpkgs.nixlore.dev>
In-Reply-To: <270558@nixpkgs.nixlore.dev>
References: <270558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270558#issuecomment-1833939470
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem is that the upgrade to the default breaks a user's system. If they have some weird custom init.el that depends on features deprecated or changed in 29, that breaks their setup. We don't usually backport stuff like that unless it's absolutely necessary.

As I said, Emacs is not just some dependency of elisp packages in Nixpkgs, it's a whole ecosystem.

It's like updating GNOME in the middle of the release. We don't do that either.

> Maintenance burden is a thing.

As mentioned, I don't think it's in any way significant.

Should it become an actual burden to someone any time soon, they can remove it at that point.

Removal should absolutely not happen in stable. We shipped with it and it should stay available in stable.
