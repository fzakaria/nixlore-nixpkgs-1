From: "anna328p" <anna328p@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: enable sysusers by default
Date: Sun, 18 Aug 2024 23:13:02 +0000
Message-ID: <264879.c2295429111@nixpkgs.nixlore.dev>
In-Reply-To: <264879@nixpkgs.nixlore.dev>
References: <264879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264879#issuecomment-2295429111
X-GitHub-Login: anna328p
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is still the case that before https://github.com/NixOS/nixpkgs/commit/d43e323b4aa9ddace802bd12f3fcc34b7701f53e, upon setting `systemd.sysusers.enable = true;` my configuration built and activated without issue; I did not notice any problems with UID assignment or password changes because, due to using a tmpfs as `/`, my configuration had set the UID explicitly and set the user's password using the `initialHashedPassword` option. After https://github.com/NixOS/nixpkgs/commit/d43e323b4aa9ddace802bd12f3fcc34b7701f53e, my config did not build anymore and I needed to spend an hour tracking down a chain of poorly documented changes that had caused it.

(I was not present in whatever discussions led to this change; it feels like the general assumption is that I should have known this would happen.)

I would like to request the following changes to the assertion added in https://github.com/NixOS/nixpkgs/commit/d43e323b4aa9ddace802bd12f3fcc34b7701f53e to avoid unexpectedly breaking people's configs with no warning:
- if possible, a stopgap solution: make the assertion conditional on all normal users' options being compatible with sysusers, such as using only `initialHashedPassword` or equivalent and setting the UID explicitly.
- a better error message that explains what happened and what needs to be changed.
