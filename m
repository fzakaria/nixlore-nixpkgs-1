From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] postgresql_11: remove
Date: Mon, 30 Oct 2023 09:39:11 +0000
Message-ID: <264250.c1784816527@nixpkgs.nixlore.dev>
In-Reply-To: <264250@nixpkgs.nixlore.dev>
References: <264250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264250#issuecomment-1784816527
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should an entry be added in pkgs/top-level/aliases.nix?

This wasn't done in the past and I don't see a reason to do this (assuming you mean an alias like `postgresql_11 = throw "...";`): AFAIK this mostly happens when an entire package is thrown out or when a major version is dropped not only on unstable, but everywhere including stable (one example for this is the Linux kernel).

In this case it's mostly a matter of reading the release notes or getting an error when evaluating your NixOS deployment which should be sufficient IMHO.

> What about postgresql_10?

Assuming you mean that this isn't in the `package = ...` expression: to be frank, I don't know. But if I had to guess there was no stateVersion of NixOS which defaulted to postgresql_10, so no reason to have it here. Seems out of scope to me though (unless I'm missing something).
