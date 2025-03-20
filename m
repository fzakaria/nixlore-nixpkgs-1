From: "Patryk27" <Patryk27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: set `FD_SETSIZE` and `DARWIN_UNLIMITED_SELECT` on darwin
Date: Thu, 20 Mar 2025 22:48:55 +0000
Message-ID: <391407.c2741831841@nixpkgs.nixlore.dev>
In-Reply-To: <391407@nixpkgs.nixlore.dev>
References: <391407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391407#issuecomment-2741831841
X-GitHub-Login: Patryk27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Couple of other counterpoints:

> If this limit is expanded to infinity, [...]

Ok, but this commit doesn't expand the limit to infinity.

> what is there to prevent a full on overflow of FileDescriptors [...]

I mean, the limit itself? Not sure I follow as this commit doesn't _remove_ any limit whatsoever.

> there is a long history of using these kinds of surfaces for attack purposes, as well as performance going to hell. 

I'd like to see some specifics as well, for both claims.

> and it will expose where the exact issue is

The issue is that Emacs (well, lsp-mode) is trying to create too many file watchers; it's a known issue.
