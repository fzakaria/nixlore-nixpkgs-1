From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] earlyoom: use upstream systemd service and add proper test
Date: Thu, 01 Aug 2024 23:58:24 +0000
Message-ID: <331580.c2264238598@nixpkgs.nixlore.dev>
In-Reply-To: <331580@nixpkgs.nixlore.dev>
References: <331580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331580#issuecomment-2264238598
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It seems that we have `withManpage` option even though manual is installed to a separate output `man`. If user only get `out` in their closure when documentation is disabled, why would we need a separate `withManpage` flag? Could we remove and always enable it?

Building the manpage requires extra programs, namely `pandoc` and its dependencies (including GHC).
Because of it, manpage building and installation are optional.

Further, it is desirable to split outputs. A more restricted host environment can be stripped of some otherwise undesirable files to save space.
