From: "JulienMalka" <JulienMalka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/syncoid: change sshKey options to disallow path-types
Date: Thu, 09 Nov 2023 08:06:04 +0000
Message-ID: <266284.c1803335515@nixpkgs.nixlore.dev>
In-Reply-To: <266284@nixpkgs.nixlore.dev>
References: <266284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266284#issuecomment-1803335515
X-GitHub-Login: JulienMalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> Not sure if we're quite on the same page about why I want this. It's a pedagogical issue for users, rather than anything about transformation as such. I don't want users supplying path-types to other options and being extra surprised and confused later when it copies to the nix store. After all, they already "found out it doesn't do that" from the behavior of this option. Consistency in behavior, and ease of learning the ecosystem's patterns, is what I'm going for.

I do understand why you want this change and why this brings more consistency to the behavior of the `types.path` type. However, I also think this makes us loose quite a lot in terms of readability. The type of the option is displayed on `search.nixos.org` and is a piece of information the user will read in order to understand what the option does. With an `str` type, the user may think they have to paste their ssh key here which is arguably worse. Additionally, types are used to validate the data entered by the user. While Nix would give a type error in case the user did not provide a path, with this change the error would happen at runtime and probably be harder to debug.
