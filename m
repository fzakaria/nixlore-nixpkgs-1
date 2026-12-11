From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] desktopToDarwinBundle: use magick instead of magick convert
Date: Fri, 11 Dec 2026 12:58:29 +0000
Message-ID: <596951.c7621220116@nixpkgs.nixlore.dev>
In-Reply-To: <596951@nixpkgs.nixlore.dev>
References: <596951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596951#issuecomment-7621220116
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't do Darwin stuff, but this change makes sense to me on paper.

I was just looking at this and did some testing, if it merges any darwin package that reaches `resizeIcon` will fail to build. Plain `magick` applies operations in order, and -scale needs an image already read in. magick convert accepted options before the input file.
